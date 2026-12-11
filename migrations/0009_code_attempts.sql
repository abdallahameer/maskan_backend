-- Wrong-code counters (a code stops working after 5 wrong guesses)
ALTER TABLE pending_signups ADD COLUMN attempts INTEGER NOT NULL DEFAULT 0;
ALTER TABLE users ADD COLUMN reset_attempts INTEGER NOT NULL DEFAULT 0;

-- Emails are now always saved in lower case, so old rows must match
UPDATE users SET email = lower(email);
UPDATE pending_signups SET email = lower(email);
