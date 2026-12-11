import { Hono } from "hono";
import {
  sendEmail,
  generateCode,
  newCodeExpiry,
  sentTooRecently,
  normalizeEmail,
  escapeHtml,
  MAX_CODE_ATTEMPTS,
} from "../../utils/email";
import type { Bindings } from "./types";
import { makeToken } from "./token";

const signupConfirmation = new Hono<{ Bindings: Bindings }>();

signupConfirmation.post("/confirm-signup", async (c) => {
  const body = await c.req.json();
  const email = normalizeEmail(body.email);
  const code = typeof body.code === "string" ? body.code.trim() : "";

  if (!email || !code) {
    return c.json({ error: "الرجاء إدخال البريد الإلكتروني والرمز" }, 400);
  }

  const pending = await c.env.DB.prepare(
    "SELECT * FROM pending_signups WHERE email = ?",
  )
    .bind(email)
    .first<{
      name: string;
      email: string;
      password_hash: string;
      code: string;
      expires_at: string;
      attempts: number;
    }>();

  if (!pending) {
    return c.json({ error: "لا يوجد طلب تسجيل نشط لهذا البريد" }, 400);
  }
  if (new Date(pending.expires_at) < new Date()) {
    return c.json(
      { error: "انتهت صلاحية الرمز، الرجاء التسجيل مرة أخرى" },
      400,
    );
  }
  if (pending.attempts >= MAX_CODE_ATTEMPTS) {
    return c.json(
      { error: "تجاوزت عدد المحاولات، الرجاء التسجيل مرة أخرى" },
      429,
    );
  }
  if (pending.code !== code) {
    // Count the wrong guess. After too many, the code stops working.
    await c.env.DB.prepare(
      "UPDATE pending_signups SET attempts = attempts + 1 WHERE email = ?",
    )
      .bind(email)
      .run();
    return c.json({ error: "رمز التحقق غير صحيح" }, 400);
  }

  let userId: number;
  try {
    const result = await c.env.DB.prepare(
      "INSERT INTO users (name, email, password_hash, is_verified) VALUES (?, ?, ?, 1)",
    )
      .bind(pending.name, pending.email, pending.password_hash)
      .run();
    userId = result.meta.last_row_id as number;
  } catch {
    // The email got an account in the meantime (for example with Google).
    return c.json({ error: "البريد الإلكتروني مستخدم بالفعل" }, 409);
  }

  await c.env.DB.prepare("DELETE FROM pending_signups WHERE email = ?")
    .bind(email)
    .run();

  const token = await makeToken(userId, pending.email, c.env.JWT_SECRET);

  return c.json(
    { token, user: { id: userId, name: pending.name, email: pending.email } },
    201,
  );
});

signupConfirmation.post("/resend-signup-code", async (c) => {
  const body = await c.req.json();
  const email = normalizeEmail(body.email);

  const pending = await c.env.DB.prepare(
    "SELECT name, expires_at FROM pending_signups WHERE email = ?",
  )
    .bind(email)
    .first<{ name: string; expires_at: string }>();

  if (!pending) {
    return c.json({ error: "لا يوجد طلب تسجيل نشط لهذا البريد" }, 400);
  }
  if (sentTooRecently(pending.expires_at)) {
    return c.json(
      { error: "الرجاء الانتظار دقيقة قبل المحاولة مرة أخرى" },
      429,
    );
  }

  const code = generateCode();
  const expires = newCodeExpiry();

  // A new code starts with a fresh set of attempts.
  await c.env.DB.prepare(
    "UPDATE pending_signups SET code = ?, expires_at = ?, attempts = 0 WHERE email = ?",
  )
    .bind(code, expires, email)
    .run();

  try {
    await sendEmail(
      c.env.RESEND_API_KEY,
      email,
      "رمز التحقق - Maskan",
      `<p>مرحباً ${escapeHtml(pending.name)}،</p><p>رمز التحقق الخاص بك هو: <strong>${code}</strong></p><p>صالح لمدة 15 دقيقة.</p>`,
    );
  } catch (err) {
    console.log("Email send failed:", err);
    return c.json({ error: "فشل إرسال رمز التحقق، حاول مرة أخرى" }, 500);
  }

  return c.json({ success: true });
});

export default signupConfirmation;
