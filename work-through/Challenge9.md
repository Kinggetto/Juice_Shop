Challenge 9 — “SSRF / Server-side fetch abuse”
Difficulty: Hard
Objective:

Use a feature that accepts a URL and causes the server (not you) to make a request. From that, access an internal-only endpoint normally unreachable from your browser.

1. Understand the SSRF attack surface

Look for any functionality where the server retrieves a resource, such as:

“Upload by URL”

“Fetch image from URL”

“Generate preview from URL”

“Check coupon from external API”

“Fetch metadata”

Juice Shop examples include:

The URL-based image upload

The product image fetch endpoint

The /api/profile/image-url style routes (depending on version)

If you can provide a URL and the server fetches it, that’s your SSRF test point.

2. Detect if the endpoint is vulnerable

Start with a benign test request:

http://example.com


If the server fetches it and shows:

The image,

The content,

Or an error that reveals server-side fetching,

…it means the parameter is likely SSRF-capable.

3. Test localhost/Internal addresses

Try the loopback interfaces:

http://127.0.0.1
http://127.0.0.1:3000
http://localhost:3000
http://0.0.0.0:3000
http://[::1]:3000


Tips:

Juice Shop backend usually listens on 3000 internally.

Even if your browser can’t reach localhost:3000, the server can because it’s running on that machine.

Observe the difference:

If you get a different error,

Or a response that looks like a JSON API,

Or server debug text,

…you have found SSRF behavior.

4. Test internal endpoints

Try common internal endpoints in Juice Shop:

http://127.0.0.1:3000/ftp
http://127.0.0.1:3000/robots.txt
http://127.0.0.1:3000/metrics
http://127.0.0.1:3000/api
http://127.0.0.1:3000/rest/products


Or the known SSRF-target challenge endpoint in many Juice Shop versions:

http://127.0.0.1:3000/solve/challenge/...


Look for responses that return:

JSON,

challenge text,

unexpected internal data.

5. Detect URL filters & bypass

If the application blocks “localhost” or “127.0.0.1”, try:

Alternative encodings
http://2130706433/          # Decimal for 127.0.0.1
http://0x7f000001/          # Hexadecimal
http://127.1/               # Short-hand
http://127.0.0.1:3000@evil.com   # Userinfo trick (some SSRF bypasses)

DNS-based bypass

If DNS rebinding is allowed (rare in labs), try:

http://localtest.me
http://127.0.0.1.nip.io

6. Verify the challenge

You succeed when the server returns internal-only content, for example:

Internal API JSON from /rest/product-reviews

An internal challenge string (e.g., “SSRF succeeded”)

Anything from an endpoint your browser cannot normally access

Juice Shop usually displays a green challenge solved banner.

7. Safety Reminder

✔ Test only inside your own lab
✔ Do not probe internal networks that are not part of the lab
✔ Do not access real systems or PII
✔ Keep all SSRF attempts limited to localhost / 127.0.0.1