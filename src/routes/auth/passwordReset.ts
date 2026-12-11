import { Hono } from "hono";
import { hashPassword } from "../../utils/password";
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

const passwordReset = new Hono<{ Bindings: Bindings }>();

passwordReset.post("/forgot-password", async (c) => {
  const body = await c.req.json();
  const email = normalizeEmail(body.email);

  if (!email) {
    return c.json({ error: "الرجاء إدخال البريد الإلكتروني" }, 400);
  }

  const user = await c.env.DB.prepare(
    "SELECT id, name, reset_code_expires FROM users WHERE email = ?",
  )
    .bind(email)
    .first<{ id: number; name: string; reset_code_expires: string | null }>();

  // Always return success, even if the email isn't found or a code was just
  // sent: this avoids letting someone check which emails are registered.
  if (!user || sentTooRecently(user.reset_code_expires)) {
    return c.json({ success: true });
  }

  const code = generateCode();
  const expires = newCodeExpiry();

  await c.env.DB.prepare(
    "UPDATE users SET reset_code = ?, reset_code_expires = ?, reset_attempts = 0 WHERE id = ?",
  )
    .bind(code, expires, user.id)
    .run();

  try {
    await sendEmail(
      c.env.RESEND_API_KEY,
      email,
      "إعادة تعيين كلمة المرور - Maskan",
      `<p>مرحباً ${escapeHtml(user.name)}،</p><p>رمز إعادة تعيين كلمة المرور: <strong>${code}</strong></p><p>صالح لمدة 15 دقيقة.</p>`,
    );
  } catch (err) {
    // Not shown to the user (the answer must look the same either way).
    console.log("Email send failed:", err);
  }

  return c.json({ success: true });
});

passwordReset.post("/reset-password", async (c) => {
  const body = await c.req.json();
  const email = normalizeEmail(body.email);
  const code = typeof body.code === "string" ? body.code.trim() : "";
  const newPassword =
    typeof body.newPassword === "string" ? body.newPassword : "";

  if (!email || !code || !newPassword) {
    return c.json({ error: "الرجاء تعبئة جميع الحقول" }, 400);
  }
  if (newPassword.length < 8) {
    return c.json({ error: "كلمة المرور يجب ألا تقل عن 8 أحرف" }, 400);
  }
  if (newPassword.length > 128) {
    return c.json({ error: "كلمة المرور طويلة جداً" }, 400);
  }

  const user = await c.env.DB.prepare(
    "SELECT id, reset_code, reset_code_expires, reset_attempts FROM users WHERE email = ?",
  )
    .bind(email)
    .first<{
      id: number;
      reset_code: string | null;
      reset_code_expires: string | null;
      reset_attempts: number;
    }>();

  if (!user || !user.reset_code) {
    return c.json({ error: "رمز غير صالح" }, 400);
  }
  if (new Date(user.reset_code_expires!) < new Date()) {
    return c.json({ error: "انتهت صلاحية الرمز" }, 400);
  }
  if (user.reset_attempts >= MAX_CODE_ATTEMPTS) {
    return c.json({ error: "تجاوزت عدد المحاولات، اطلب رمزاً جديداً" }, 429);
  }
  if (user.reset_code !== code) {
    // Count the wrong guess. After too many, a new code must be requested.
    await c.env.DB.prepare(
      "UPDATE users SET reset_attempts = reset_attempts + 1 WHERE id = ?",
    )
      .bind(user.id)
      .run();
    return c.json({ error: "رمز غير صحيح" }, 400);
  }

  const passwordHash = await hashPassword(newPassword);

  await c.env.DB.prepare(
    "UPDATE users SET password_hash = ?, reset_code = NULL, reset_code_expires = NULL, reset_attempts = 0 WHERE id = ?",
  )
    .bind(passwordHash, user.id)
    .run();

  return c.json({ success: true });
});

export default passwordReset;
