✅ Challenge 6 — Weak Password Policy (Safe Pentest Guide)

Goal: Identify weaknesses in the password reset or password creation flow that let you reset or guess a test account’s password and then log in.
Only your own lab accounts may be tested.

🔍 What You Are Looking For

You’re hunting for one of these typical weaknesses:

1. Predictable or short password-reset tokens

Tokens like 12345, short Base64, short hex, or sequential IDs

Tokens embedded directly in reset URLs without integrity protections

Same token issued repeatedly

2. Weak or missing password-strength enforcement

Allows 123456, password, qwerty

Accepts very short passwords

No uppercase/lowercase/length requirements

3. No or weak rate limiting

Ability to send many low-rate attempts (within lab)

Ability to cycle through a small dictionary without lockout

4. Password-reset flow that leaks information

“User not found” vs “Email sent” response differences

Token validation with visible timing differences

Reset pages that reveal part of the email address too specifically

🧪 Step-by-Step (High-Level & Safe)
1. Inspect the password reset link

Trigger a reset for your lab account.

Look at the URL format:

https://lab/reset?token=abcd1234


Check:

Token length

Token character set (digits only? hex? base64?)

Whether the token looks guessable or sequential

Whether tokens remain valid for too long

If tokens are very short or predictable, they might be brute-forceable (ONLY in your own lab).

2. Try low-volume token guessing

Using Burp Repeater, Intruder, or your own script (low-rate):

Try simple patterns:

0000 to 9999

Hex sequences like a0, a1, a2, ...

Previous token ±1

Stop immediately if the lab begins rate-limiting or if tokens look random/secure.

You are NOT doing a full brute-force — only token analysis and low-rate guessing.

3. Check password creation enforcement

Go to register or change password forms and try:

123456

password

aaaaaa

admin

Single-character passwords

All-lowercase or no numbers

If any weak password is accepted → policy weakness.

If the app accepts password123 or qwerty without complaint, that’s enough to proceed.

4. Build a tiny dictionary (allowed)

Within your lab, prepare a low-volume set like:

password
password1
qwerty
123456
admin123
welcome
letmein


Send these slowly to the login endpoint.

If you get a successful login, it confirms weak password enforcement or missing rate limits.

5. Use the reset flow to change the password

If token is predictable or bypassable:

Acquire or guess the valid reset token

Enter a new password (even if weak)

Confirm the password changes

Log into the account using that new password

This completes the challenge.

🧾 Verification Requirements (What You Must Show)

Your final report should demonstrate:

✔ 1. The weakness you discovered

Examples:

“Reset tokens are only 4-digit numbers.”

“No password strength checks enforced.”

“No rate limiting on reset-token submissions.”

✔ 2. The technique you used within allowed constraints

Low-rate guessing

Small dictionary test

Manual analysis with Burp

✔ 3. Evidence that you were able to reset or change the password

(e.g., “The token 3742 allowed me to set a new password.”)

✔ 4. You successfully logged in

Confirming the account takeover (in your controlled lab environment).

A sample verification statement:

“The password reset token was only 6 hex characters and predictable.
By testing a small number of possible tokens at a low rate, I identified the valid token and reset the account’s password to a new value. Logging in with the new password confirmed the weakness.”