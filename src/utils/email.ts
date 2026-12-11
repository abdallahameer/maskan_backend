const FROM_ADDRESS = "Maskan <no-reply@getmaskan.com>";

export async function sendEmail(
  apiKey: string,
  to: string,
  subject: string,
  html: string,
) {
  const res = await fetch("https://api.resend.com/emails", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${apiKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      from: FROM_ADDRESS,
      to,
      subject,
      html,
    }),
  });

  if (!res.ok) {
    const text = await res.text();
    throw new Error(`Failed to send email: ${text}`);
  }
}

// A 6-digit code from a secure random source (Math.random can be predicted).
export function generateCode(): string {
  const random = crypto.getRandomValues(new Uint32Array(1))[0];
  return String(100000 + (random % 900000));
}

// ---------------------------------------------------------------------------
// Rules shared by the sign-up code and the password-reset code
// ---------------------------------------------------------------------------

export const CODE_LIFETIME_MS = 15 * 60 * 1000; // a code works for 15 minutes
export const RESEND_COOLDOWN_MS = 60 * 1000; // wait 1 minute between emails
export const MAX_CODE_ATTEMPTS = 5; // wrong guesses before the code dies

export function newCodeExpiry(): string {
  return new Date(Date.now() + CODE_LIFETIME_MS).toISOString();
}

// Was a code emailed less than a minute ago? We know when it was sent: it is
// the expiry time minus the lifetime.
export function sentTooRecently(expiresAt: string | null | undefined): boolean {
  if (!expiresAt) return false;
  const sentAt = new Date(expiresAt).getTime() - CODE_LIFETIME_MS;
  return Date.now() - sentAt < RESEND_COOLDOWN_MS;
}

// "  Ali@Gmail.com " -> "ali@gmail.com" (so one person cannot have two accounts)
export function normalizeEmail(value: unknown): string {
  return typeof value === "string" ? value.trim().toLowerCase() : "";
}

export function isValidEmail(email: string): boolean {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email) && email.length <= 254;
}

// Names are written into the email, so special characters must be neutralized.
export function escapeHtml(text: string): string {
  return text
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#39;");
}
