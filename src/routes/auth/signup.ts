import { Hono } from "hono";
import { hashPassword } from "../../utils/password";
import {
  sendEmail,
  generateCode,
  newCodeExpiry,
  sentTooRecently,
  normalizeEmail,
  isValidEmail,
  escapeHtml,
} from "../../utils/email";
import type { Bindings } from "./types";

const signup = new Hono<{ Bindings: Bindings }>();

signup.post("/signup", async (c) => {
  const body = await c.req.json();
  const name = typeof body.name === "string" ? body.name.trim() : "";
  const email = normalizeEmail(body.email);
  const password = typeof body.password === "string" ? body.password : "";

  if (!name || !email || !password) {
    return c.json({ error: "الرجاء تعبئة جميع الحقول" }, 400);
  }
  if (name.length > 60) {
    return c.json({ error: "الاسم طويل جداً" }, 400);
  }
  if (!isValidEmail(email)) {
    return c.json({ error: "البريد الإلكتروني غير صالح" }, 400);
  }
  if (password.length < 8) {
    return c.json({ error: "كلمة المرور يجب ألا تقل عن 8 أحرف" }, 400);
  }
  if (password.length > 128) {
    return c.json({ error: "كلمة المرور طويلة جداً" }, 400);
  }

  const existingUser = await c.env.DB.prepare(
    "SELECT id FROM users WHERE email = ?",
  )
    .bind(email)
    .first();

  if (existingUser) {
    return c.json({ error: "البريد الإلكتروني مستخدم بالفعل" }, 409);
  }

  // Do not let one email be mailed again and again.
  const previous = await c.env.DB.prepare(
    "SELECT expires_at FROM pending_signups WHERE email = ?",
  )
    .bind(email)
    .first<{ expires_at: string }>();
  if (previous && sentTooRecently(previous.expires_at)) {
    return c.json(
      { error: "الرجاء الانتظار دقيقة قبل المحاولة مرة أخرى" },
      429,
    );
  }

  const passwordHash = await hashPassword(password);
  const code = generateCode();
  const expires = newCodeExpiry();

  // Replace any previous unfinished signup attempt for this email.
  await c.env.DB.prepare("DELETE FROM pending_signups WHERE email = ?")
    .bind(email)
    .run();

  await c.env.DB.prepare(
    `INSERT INTO pending_signups (name, email, password_hash, code, expires_at)
     VALUES (?, ?, ?, ?, ?)`,
  )
    .bind(name, email, passwordHash, code, expires)
    .run();

  try {
    await sendEmail(
      c.env.RESEND_API_KEY,
      email,
      "رمز التحقق - Maskan",
      `<p>مرحباً ${escapeHtml(name)}،</p><p>رمز التحقق الخاص بك هو: <strong>${code}</strong></p><p>صالح لمدة 15 دقيقة.</p>`,
    );
  } catch (err) {
    console.log("Email send failed:", err);
    return c.json({ error: "فشل إرسال رمز التحقق، حاول مرة أخرى" }, 500);
  }

  return c.json({ success: true, email }, 201);
});

export default signup;
