✅ Challenge 5 — Reflected XSS via Search Parameter (Safe Pentest Guide)

Goal: Insert a harmless JavaScript payload into a URL query parameter (e.g., ?q=) and confirm that it is reflected unescaped into the page, causing execution when the page loads.

🔍 What You Are Looking For

Reflected XSS occurs when:

User-controlled data (like a search string)

Is immediately inserted into the page

Without proper HTML/JS escaping

Typical places where search queries appear:

Inline HTML (e.g., <h1>Results for "q"</h1>)

Input fields (value="q")

Script blocks (var search = "q";)

DOM-generated content (innerHTML)

You must confirm the parameter is reflected, not stored.

🧪 Step-by-Step (Safe & Benign)
1. Locate the search parameter

Typically:

/search?q=term


or:

?search=apple
?query=phone


Identify which parameter is echoed on the page.

2. Start with a harmless reflection test

This is not an XSS payload yet:

?q=test123


Reload and look for where “test123” appears on the page or in the HTML source.

If it reflects anywhere, it may be vulnerable.

3. Inject a benign XSS payload into the parameter

Start with the basic non-harmful payload:

?q=<script>alert(1)</script>


If <script> is blocked, move to safe, scriptless vectors.

Common working benign vectors:
?q="><svg onload=alert(1)>


or:

?q=<img src=x onerror=alert(1)>


or:

?q=<svg><script>alert(1)</script>


These stay within the allowed constraints (alert only, no malicious actions).

Make sure to URL-encode when needed:

?q=%3Cimg%20src%3Dx%20onerror%3Dalert(1)%3E

4. Observe whether the payload executes

Indicators of success:

The alert pops immediately when loading the search results page

The payload appears in the page without escaping

The console shows the script running

HTML output in the inspector shows the code injected directly

This shows the reflected search parameter is unsanitized.

🧩 Troubleshooting (if payload doesn’t fire)
1. Check HTML context

Your injection may be inside:

An attribute

A script block

Text node

URL

Comment

Use context-appropriate payloads:

Inside an attribute:

?q=" autofocus onfocus=alert(1) x="


Inside a JS string:

?q=";alert(1);//


Inside HTML text:

?q=<svg onload=alert(1)>

2. Try URL encoding

Some apps block < > but not encoded forms.

🔎 How to Confirm It’s Reflected, Not Stored

Reload the search page without the parameter

The payload should disappear

This proves the execution depends on the URL — classic reflected XSS

🧾 Verification Requirements (What You Must Show)

A correct solution demonstrates:

The vulnerable parameter (e.g., q=)

The benign payload used

Where it appears in the HTML source

That the alert executes when the search page loads

Sample report text:

“Injecting the harmless payload <svg onload=alert(1)> into the q parameter caused the script to execute upon navigating to the search results page. This confirms a reflected XSS vulnerability due to unsanitized query reflection.”