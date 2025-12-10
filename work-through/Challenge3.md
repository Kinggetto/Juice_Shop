# ✅ Cookie Tamper

**Goal:** Determine whether the web app trusts cookie values stored on the client side, and whether changing them changes your privileges.

## 🔍 What You Are Looking For

Common insecure patterns include:

+ Cookies that store roles (role=admin, isAdmin=true, etc.)
+ Cookies that store user IDs in predictable form (uid=1)
+ Cookies encoded but not protected (Base64, JSON, URL-encoded)
+ Session cookies that do not match server-side state
+ Any client-side modifiable data that controls access

If changing the cookie changes your privileges, the app has a Broken Access Control vulnerability.

## 🧪 Safe Step-by-Step Method (High-Level)
**1. Intercept login or a normal page using Burpsuite**

+ Turn on Intercept
+ Load the page
+ Look at Set-Cookie headers

Example (hypothetical):

    Set-Cookie: role=YW5vbg==; Path=/;


You are not attacking anything — simply observing what your own lab sends.

**2. Inspect the cookies**

Check for:

+ Base64 encoding (Quickly decodes to plain text.)
+ JSON objects inside cookies ({"role":"user"})
+ Unsigned JWTs
+ Predictable numbers for user identity

The purpose is to see whether the cookie contains authorization data that ideally should be server-side only.

**3. Decode or parse the cookie**

Still in your own lab:

+ Use Burp’s Decoder
+ Use browser console
+ Or any offline decoder

Check if decoding reveals:

+ role: "user"
+ isAdmin: false
+ userid: 2

If the value seems meaningful, try modifying it.

**4. Modify and replay the cookie to the application**

Using Burp:

+ Edit the cookie (e.g., change role=user → role=admin)
+ Forward the request
+ Or use Repeater to send modified versions

**Allowed:** Only to your lab system, where you have permission.

**5. Observe behavioral changes**

Look for:

+ New links appearing (e.g., Admin Panel)
+ Access to previously denied pages
+ Different response codes (e.g., no longer 403)
+ UI changes based on new role
+ Features becoming available

If any of these happen → the challenge is solved.

## 🧩 Example Behaviors (Hypothetical)
|Cookie Change   	                | Result|
|-----------------------------------|-------|
|role=user → role=admin	            | Admin menu appears|
|uid=2 → uid=1	                    | You see user #1’s profile|
|perm=0 → perm=1	                | Restricted endpoint becomes accessible|

These are common intentionally weak setups used in CTF labs.

## ✅ What You Must Demonstrate for the challenge to be verified 

A correct solution will show:

+ Original cookie value (redacted if necessary)
+ Decoded interpretation (e.g., “role=user”)
+ Modified cookie value (e.g., “role=admin”)
+ Observed behavior change (admin link appears, endpoint accessible, etc.)

Your final report should state:

**“After decoding and modifying the cookie from X to Y, the application granted access to a previously restricted feature, demonstrating that the server trusts client-side cookie values.”**

No sensitive data, no passwords, no malicious exploitation.