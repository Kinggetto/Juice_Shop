✅ Challenge 7 — IDOR: Access Another User’s Data (Safe Pentest Guide)

Goal: Identify insecure direct object references that let one authenticated user access another user’s resources by simply changing an ID in a URL or parameter.

🔍 What You Are Looking For

Common signs of IDOR:

1. Predictable numeric identifiers

Examples:

/api/orders/1

/user/5/profile

/api/cart?userId=2

/download?file=123

2. Client-controlled parameters used directly by the server

If the app trusts your userId or orderId parameter without checking authorization, you can access someone else’s object.

3. Lack of authorization checks

If the backend only checks “is the user logged in?” instead of “does this user own this resource?”, IDOR is possible.

4. Different responses for valid vs invalid objects

HTTP 200 for someone else’s order

HTTP 403 or 404 for blocked ones

Full JSON object visible with a foreign ID

🧪 Step-by-Step (Safe, High-Level)
1. Locate a request that returns user-owned data

Examples:

Viewing your order history

Editing your profile

Viewing your invoice

Downloading your documents

Viewing your shopping cart

Use developer tools or Burp to observe the exact request.

2. Inspect the request structure

Look for:

URL path IDs
/api/orders/7

Query parameters
?userId=3

JSON body
{ "profileId": 2 }

This is your test injection point.

3. Swap the ID with another value

Since this is your lab, you may:

Increment the ID
/api/orders/8

Decrement the ID
/api/orders/6

Try user IDs like 1, 2, 3

Try object IDs you know exist via test accounts

Allowed: Only access resources belonging to lab/CTF users you control or are allowed to test.

4. Observe differences in responses

You may see:

Unexpected 200 OK
→ The vulnerable case.

A different user’s object (e.g., their address, order contents)

Editable fields belonging to someone else

Error changes (e.g., 403 vs 404) that leak information

JSON responses with foreign data

If the server returns another user’s data without authorization → IDOR confirmed.

5. Attempt safe modification

If you find an editable IDOR endpoint:

Change another user’s shipping address

Modify a product review

Change account preferences

Update an order comment

All done only within test accounts in the lab.

If the operation succeeds, you’ve demonstrated an IDOR leading to unauthorized modification.

🧾 Verification Requirements (for your challenge submission)

Your solution should demonstrate:

✔ 1. The endpoint tested

(e.g., GET /api/orders/7)

✔ 2. The ID you changed

(e.g., changed 7 → 8)

✔ 3. The unauthorized data you accessed

(e.g., “I could see testuser2’s order details”)

✔ 4. Proof that the server did not check authorization

(e.g., successful 200 response with foreign data)

✔ 5. (Optional) Successful unauthorized modification

(e.g., “I updated the comment on a test account’s order using IDOR”)

Your verification statement might look like:

“By incrementing the order ID from /api/orders/3 (my order) to /api/orders/4, the server returned another test account’s order details with a 200 OK response, confirming an IDOR vulnerability. No authorization checks were enforced.”