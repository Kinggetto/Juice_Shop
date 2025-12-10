# OWASP Juice Shop

This repository contains a minimal Docker Compose setup to install **OWASP Juice Shop** locally on a Linux machine, Juice Shop pentesting report , a challenge list, and Work through Solutions to the Challenges.
> Files in this Repository:
> - `start_juice_shop.sh` — launches the **juice-shop** and installs any needed service to run the app safely.
> - `Over view web pentesting report` — The report intellings all the vulnalability fund and solutions 
> - `Juice Shop Chllenges` — list of challenges and purpose of the challenge.
> - `Work-through` — contains file solutions to the Juice shop challenges.

## Quick overview

- Juice Shop web application runs on container port `3000`.
- Host port is `3000` by default (accessible at `http://localhost:3000`).
- Data is persisted to `./juice_data` (so solved challenges and scores survive restarts).

**Security & legal notes**

Juice Shop is intentionally vulnerable. Run it only in an isolated, controlled environment (local VM or isolated host).

Do not expose this to the public internet.

Do not test systems you do not own or have permission to test.