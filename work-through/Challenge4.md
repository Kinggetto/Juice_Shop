✅ Challenge 4 — Stored XSS in a Comment Box (Safe Pentest Guide)

Goal: Insert a harmless JavaScript payload into a comment or review form and verify that it is stored and executed when another user loads the page.

🔍 What You’re Looking For

Stored XSS usually occurs when the application:

Saves user-input text (comments, reviews, profile fields, etc.)

Displays that text to other users

Fails to sanitize or escape the input properly

You are testing whether the stored data is rendered as executable HTML/JS.

🧪 Step-by-Step — Safe & Authorized Approach
1. Identify an input field that stores user content

Typical places:

Comment sections

Product reviews

Profile descriptions

Guestbook entries

This is your injection point.

2. Submit a simple, harmless test payload

Start with the classic, benign test:

<script>alert(1)</script>


This is allowed because:

It is non-harmful

It’s the standard test for XSS

It does not steal anything or perform malicious actions

If the app filters <script>, try safe variations:

HTML-encoded:

<img src=x onerror=alert(1)>


Event handlers:

<b onmouseover="alert(1)">Hover me</b>


Still benign, still lab-safe.

3. Confirm that the application stores your payload

Reload the page where comments appear.
If the app stored the HTML as-is, you’ll see your payload in the source or rendered output.

But the actual test requires another user context.

4. View the page as another user

Options:

Log out and view the page as a guest

Use a separate browser / incognito window

Use a second test account

Replay using Burp with another session cookie

The goal is to simulate someone else viewing your stored content.

5. Observe whether your payload executes

Success indicators:

Your benign alert(1) executes

You see script-based behavior when the page loads

Developer console logs from your test script appear

If this happens:
Stored XSS vulnerability confirmed.

🧩 If the payload is filtered or escaped

Try these common safe techniques:

1. Break out of HTML context
"><script>alert(1)</script>

2. Insert unclosed tags

Sometimes:

</textarea><script>alert(1)</script>

3. HTML events on allowed tags
<div onclick="alert(1)">Click me</div>

4. URL-based handlers
<a href="javascript:alert(1)">Click</a>


Still benign, still safe.

🧾 Verification Requirements (What You Must Demonstrate)

A complete solution shows:

The input location used (comment, review, etc.)

The benign payload you submitted

Where the payload is stored

Evidence that it executed in a different user’s view

e.g., the alert box triggered

Your report should conclude:

“The application stores user-submitted HTML/JS and renders it without sanitization. Viewing the page as another user triggered the harmless XSS payload, confirming a stored XSS vulnerability.”