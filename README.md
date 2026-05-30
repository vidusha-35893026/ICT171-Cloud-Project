# ICT171 Cloud Server Project - CyberAware

**Student:** Katipe Arachchige Vidusha Damsara Priya Gunawardhana  
**Student ID:** 35893026  
**Unit:** ICT171 – Introduction to Server Environments  
**Server IP:** 20.70.178.222  
**Domain:** cyberaware.mooo.com  
**Live Site:** https://cyberaware.mooo.com  

---

## Project Overview

CyberAware is a cybersecurity awareness website hosted on Ubuntu 
Linux via Microsoft Azure (IaaS). The site covers common cyber 
threats including phishing, password security and social 
engineering, aimed at everyday non-technical users.

---

## Server Setup Documentation

### Step 1 — Created Azure Virtual Machine

- Platform: Microsoft Azure (IaaS)
- OS: Ubuntu Server 22.04 LTS
- Size: Standard B1s
- Region: Australia East
- Opened inbound ports: 22 (SSH) and 80 (HTTP)

### Step 2 — Connected via SSH using PuTTY

Connected to the server using PuTTY on Windows:

- Host: 20.70.178.222
- Port: 22
- Username: azureuser

### Step 3 — Updated Package List

```bash
sudo apt update
```

### Step 4 — Installed Apache Web Server

```bash
sudo apt install apache2 -y
sudo systemctl enable apache2
sudo systemctl start apache2
```

### Step 5 — Created Website

Replaced the default Apache page with a custom cybersecurity 
awareness webpage using HTML and CSS:

```bash
sudo tee /var/www/html/index.html << 'EOF'
[HTML content here]
EOF
```

The page includes:
- Student ID and name
- Project description (300 words)
- License rationale (100 words)
- Cybersecurity topics: phishing, passwords, social engineering
- CC BY 4.0 license badge and link

### Step 6 — Set Up Free Domain Name

- Used FreeDNS at freedns.afraid.org
- Created subdomain: cyberaware.mooo.com
- Type: A record
- Destination: 20.70.178.222
- DNS propagated within 24 hours

### Step 7 — Installed SSL/TLS Certificate

```bash
sudo apt install certbot python3-certbot-apache -y
sudo certbot --apache -d cyberaware.mooo.com
sudo systemctl enable certbot.timer
```

Site now accessible via HTTPS with valid SSL certificate.

### Step 8 — Created Bash Script

Created a server monitoring script at /var/www/html/script.sh  
See script section below for full details.

---

## Bash Script

See [script.sh](script.sh) in this repository.

---

## License

This project is licensed under Creative Commons Attribution 4.0 
International (CC BY 4.0).  
https://creativecommons.org/licenses/by/4.0/

© Katipe Arachchige Vidusha Damsara Priya Gunawardhana, 2026
