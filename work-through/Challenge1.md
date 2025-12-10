# Hello, hidden page

## 🎯 Objective
#### To find a hidden, publicly accessible page/endpoint in OWASP Juice Shop that is **not linked** in the user interface.

#### This challenge focuses on **reconnaissance**, **HTTP basics**, and **directory enumeration**.

---

## 🧰 Tools Use
- Browser
- curl
- Gobuster

---

### **Access the Application**
Open Juice Shop in your browser:
```
http://127.0.0.1:3000/
```

### METHOD 1 **Using Gobuster to Scan for Hidden pages**

**Run this code below in your terminal after starting juice shop**

    gobuster dir -u http://127.0.0.1:3000 -w /usr/share/wordlists/dirb/common.txt --exclude-length 75002

This tells Gobuster:

+ Scan http://127.0.0.1:3000
+ Use the small common.txt wordlist
+ Ignore responses with length 75002 (the wildcard Angular response)

From output:

    /ftp                  (Status: 200) [Size: 11308]

This is the important one. Juice Shop normally hides the challenge file inside /ftp.
Everything else (500 errors, /api, /promotion, etc.) is unrelated to this challenge.

### METHOD 2 **Check `robots.txt` for Hidden Paths**
Navigate to:

http://127.0.0.1:3000/robots.txt

This file  contains entries like:

User-agent: *
Disallow: /ftp

These disallowed paths reveal potential hidden content.

### **Visit the Disallowed Directories**
Try opening each directory in the browser:

    http://127.0.0.1:3000/ftp


The `/ftp` directory is often the correct one. It may contain files such as:
- `eastere.gg`
- `legal.md`
- `package.json`
- `suspicious_errors.log`

Open each file to investigate.

### **Find the Hidden Page**
The hidden challenge page is typically found at:

http://127.0.0.1:3000/ftp/eastere.gg

Opening this file will display content acknowledging that you've discovered the hidden page.


### **Verify Completion**
When you open the correct hidden page, OWASP Juice Shop automatically updates your scoreboard and marks the challenge as **solved**.🎉 Challenge Completed!
You have successfully located an unlinked endpoint through passive recon and basic enumeration.




