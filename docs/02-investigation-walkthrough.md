# 🕵️ Modulo 02 — Indagine OSINT su NewCompany S.r.l.

## 📋 Mandato Investigativo
Sei stato incaricato di condurre un audit OSINT passivo sull'esposizione digitale di **NewCompany S.r.l.** (`http://localhost:8080`) per individuare fughe di informazioni tecniche, metadati sensibili e asset dimenticati online.

---

## 🔎 Soluzioni Passo-Passo

### 1. Web Recon & Source Code Leak
Analizzando il codice sorgente della homepage e il file `robots.txt`:
```bash
curl -s http://localhost:8080 | grep "TODO"
curl -s http://localhost:8080/robots.txt
```
* **Risultato:** Emerge un commento HTML (`porta 8081`) e la directory nascosta `/backup-interni/`. Leggendo `http://localhost:8080/backup-interni/note-migrazione.txt` si scopre il portale di staging attivo.

### 2. People OSINT & Naming Convention
Visitando `http://localhost:8080/team.html` si identificano i dipendenti chiave e lo schema email aziendale (`i.cognome@newcompany.it`):
* **Marco Rossi** (Lead DevOps) — `m.rossi@newcompany.it` (`@mrossi-dev99`)
* **Elena Bianchi** (HR Manager) — `e.bianchi@newcompany.it`

### 3. Metadata Forensics (EXIF & PDF)
Scaricando l'immagine della sede e il report PDF da `/docs/`:
```bash
curl -sO http://localhost:8080/docs/sede-roma.png
curl -sO http://localhost:8080/docs/report-2025.pdf
exiftool sede-roma.png report-2025.pdf
```
* **Risultato:** Emerge il nome della workstation interna (`Workstation-DEV04`), il server HR (`HR-PC02`) e le coordinate GPS esatte della sede (`41.8338 N, 12.4706 E` — Roma EUR).

### 4. Shadow IT & Portale Staging Esposto
Collegandosi al server di pre-produzione (`http://localhost:8081`), si accede senza autenticazione a `config.env.bak`:
* **Risultato:** Esposte credenziali DB di test (`newcomp_admin`) e il nome del bucket cloud privato (`newcompany-private-backups`).

### 5. Credential & Breach Correlation
Incrociando le email trovate nella Fase 2 con il file `http://localhost:8081/leak-sim.json`:
* **Risultato:** Gli account `m.rossi@newcompany.it` ed `e.bianchi@newcompany.it` risultano presenti in un breach esterno con password prevedibili (`Summer2024!`, `Roma1990`), esponendo l'azienda a rischi di **Credential Stuffing**.

---

## ✅ Raccomandazioni di Remediation
1. Rimuovere i commenti di sviluppo dal codice HTML di produzione e disattivare il server di staging (`8081`) o proteggerlo tramite VPN/IP Whitelisting.
2. Eseguire lo stripping automatico dei metadati (`exiftool -all=`) prima di pubblicare immagini o PDF online.
3. Implementare l'autenticazione a due fattori (MFA) e policy contro il riutilizzo delle password.
