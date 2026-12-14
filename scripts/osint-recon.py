#!/usr/bin/env python3
import re, urllib.request

TARGET = "http://localhost:8080"
STAGING = "http://localhost:8081"

print(f"[*] Avvio ricognizione passiva su {TARGET}...\n")
html = urllib.request.urlopen(TARGET).read().decode("utf-8", errors="ignore")
team = urllib.request.urlopen(f"{TARGET}/team.html").read().decode("utf-8", errors="ignore")
robots = urllib.request.urlopen(f"{TARGET}/robots.txt").read().decode("utf-8", errors="ignore")

comments = re.findall(r"<!--(.*?)-->", html)
emails = set(re.findall(r"[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}", team))
paths = re.findall(r"Disallow:\s*(.*)", robots)

print("[+] Commenti HTML rilevati:", comments)
print("[+] Email aziendali estratte:", list(emails))
print("[+] Percorsi nascosti (robots.txt):", paths)

try:
    code = urllib.request.urlopen(STAGING, timeout=2).getcode()
    print(f"[!] ALERT: Portale Staging esposto su {STAGING} (HTTP {code})")
except Exception:
    print("[-] Portale Staging non raggiungibile.")
