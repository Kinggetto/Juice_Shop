# ✅ Login Fuzz

**Goal:** Detect whether the login system leaks differences between “existing username” vs “non-existing username.”

**Constraints:** Low-rate checks only (no brute force).

## 🔍 What You’re Looking For

When you submit login attempts with controlled variables, the server may unintentionally reveal:

**Different error messages**
e.g., “User not found” vs “Invalid password”

**Different HTTP status codes**
e.g., 401 vs 404

**Different response sizes / content lengths**

**Different timing behavior**
e.g., existing-user checks take longer

**Different cookies or headers**
e.g., session cookie only appears for real users

These differences can allow you to determine user existence—which is the challenge’s objective.

## 🧪 How to Perform the Test

Below is the methodology (not exploit code):

**1. Choose a test password (e.g., “Pass123!”)**

It doesn’t need to be correct—you will use the same password for all tests so that only the username changes.

**2. Send two login attempts:**

**Attempt A:** Existing username (from your test environment)

**Attempt B:** Random username that certainly does not exist (e.g., xyz_nonexistent_1234)

Using the same password exposes differences tied to the username alone.

**3. Compare responses for differences:**

+ Capture:
+ Status code
+ Response body text
+ JSON fields
+ Headers
+ Cookies
+ Content length
+ Server timing

**4. Repeat a few times at low rate**

You’re checking for consistent differences.

### 🧩 Example of What You Might Find (Hypothetical)

These are typical patterns found in real-world assessments:
| Test        |        HTTP Code |    Body Message |      Notes |
|-------------|------------------|-----------------|------------|
| Valid username + wrong password | 401  | Invalid password | Response length: 1523 bytes |
| Invalid username   | 404  | User not found   | Response length: 1300 bytes  |	
			

Or:
| Test               |      Timing | 
| -------------------| ----------- | 
| Valid username     | ~300 ms     | 
| Invalid username   | ~120 ms     | 

Any consistent difference = username enumeration vulnerability.

## ✅ What You  demonstrate to complete the challenge:

Show that you can reliably distinguish a real username from a non-existing one based ONLY on:

+ Response text differences OR
+ Response code differences OR
+ Timing differences OR
+ Cookie/header differences
+ Your final output should look like:

“I tested username A and username B using identical passwords.
Username A produced response XYZ.
Username B produced response ABC.
These differences allow identifying which username exists.”

No credentials, no exploitation—just behavioral analysis.