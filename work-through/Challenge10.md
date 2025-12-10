Challenge 10 — “Broken access control — admin function”
Difficulty: Hard
Objective:

Perform an admin-only action (e.g., editing product details) while logged in as a normal user — proving that the server fails to enforce authorization properly.

1. Understand the attack surface

You’re looking for:

Admin-only endpoints (e.g., /api/Products, /api/Users, /api/Products/<id>)

Admin UI pages like:

#/administration

#/track-result

Admin Product Management UI

Actions such as:

Editing products

Changing prices

Deleting a user

Uploading files restricted to admin

Seeing hidden audit logs

These actions must be enforced by server-side role checks — but in many lab scenarios (including Juice Shop), the checks are accidentally (or intentionally) missing.

2. Create two accounts

For proper testing:

Account A (Admin) — use the default admin logins (Juice Shop has known admin credentials)

Account B (Normal user) — your regular account

You will capture an admin request using Account A, then replay it using Account B.

3. Capture an admin-only request in Burp Suite

Log in as admin.

Go to an admin function, e.g., edit product.

Modify some value (e.g., price 29.99 → 19.99).

Intercept the request in Burp Proxy.

Take note of:

HTTP method: often PUT or PATCH

Endpoint: e.g.,

PUT /api/Products/1


Headers:

Authorization: Bearer <admin JWT>

Body data:

{
  "id": 1,
  "name": "Awesome Juice",
  "price": 19.99
}


Save this request.

4. Attempt replay as a normal user

Stay in Burp:

Send the same admin request to Repeater.

Replace the JWT token with your normal user’s token:

Authorization: Bearer <normal-user-jwt>


Keep everything else the same:

Same HTTP method

Same URL

Same JSON body

Hit Send.

Now observe:

If you get 200 OK, 202 Accepted, or similar → the server accepted your normal-user request.

If product data changes in the UI → you have bypassed authorization.

This is the classic broken access control win.

5. Alternate method: Pure client-side admin UI

In Juice Shop, some admin functions are triggered via client-side role checks only.

Try:

Manually navigating to:

/#/administration


Or directly calling admin APIs:

DELETE /api/Users/2
PUT /api/Products/1
POST /api/Products


If these work without admin auth → broken access control is confirmed.

6. Confirm the challenge

You succeed when:

You manage to execute an admin-only action while logged in as a non-admin user.

Juice Shop displays a challenge solved banner (green notification).

You see the changes actually applied (e.g., new price or modified product).

7. Safety & Cleanup

✔ Only modify lab data
✔ Restore or reset items afterward if needed
✔ Document the action (before/after values)
✔ Do not apply these techniques outside your lab environment