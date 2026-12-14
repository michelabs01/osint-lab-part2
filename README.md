# 🔍 OSINT Lab — Parte 2: Investigazione Aziendale & Hands-On Lab

Laboratorio pratico di **Open Source Intelligence (OSINT)** e **External Attack Surface Assessment**. Prosegue il percorso teorico di **[osint-lab-part1](https://github.com/michelabs01/osint-lab-part1)** dimostrando sul campo come un analista Cyber Threat Intelligence (CTI) individua, correla e documenta fughe di dati su un'infrastruttura aziendale isolata tramite Docker (**NewCompany S.r.l.**).

## 🎯 Risultati dell'Indagine (Executive Snapshot)

Durante l'audit passivo sull'infrastruttura simulata di **NewCompany S.r.l.**, ho ricostruito l'intera catena di esposizione partendo da una singola pagina web pubblica fino a credenziali di database e account compromessi:

* **2 Server Identificati:** Sito di produzione (`:8080`) + Portale di Staging dimenticato online senza autenticazione (`:8081`).
* **2 Dipendenti Profilati:** Ricostruita la naming convention email (`i.cognome@newcompany.it`), ruoli aziendali e account GitHub del Lead DevOps (`@mrossi-dev99`).
* **2 Host Interni & Geolocalizzazione Estratti:** Rilevati hostname `Workstation-DEV04` e `HR-PC02` + coordinate GPS esatte della sede (`41.8338 N, 12.4706 E` — Roma EUR) dai metadati EXIF/PDF.
* **Credenziali DB & Bucket Cloud Esposti:** Individuato il file `config.env.bak` con utente `newcomp_admin` e bucket `newcompany-private-backups`.
* **2 Account Aziendali in Data Breach:** Correlate le email aziendali con password deboli riutilizzate (`Summer2024!`, `Roma1990`).

## 💻 Esempi Reali dalla Simulazione (Proof of Execution)

Di seguito alcuni estratti reali dei comandi eseguiti e delle evidenze raccolte durante l'investigazione sul lab Docker:

### 1. Scoperta del Server di Staging via Source Code & `robots.txt`
```bash
$ curl -s http://localhost:8080 | grep "TODO"
  <!-- TODO Marco: ricordare di rimuovere il vecchio server test sulla porta 8081! -->

$ curl -s http://localhost:8080/backup-interni/note-migrazione.txt
Migrazione completata. Vecchio portale staging su http://localhost:8081 (/config.env.bak)
```

### 2. Estrazione Forense di Hostname Interni e Coordinate GPS (`ExifTool`)
```bash
$ exiftool -Author -Creator -Software -GPSPosition sede-roma.png report-2025.pdf
======== sede-roma.png
Author       : Marco Rossi (Workstation-DEV04)
Software     : Adobe Photoshop 22.4 (Windows 10)
GPS Position : 41 deg 50' 1.68" N, 12 deg 28' 14.16" E
======== report-2025.pdf
Author       : e.bianchi
Creator      : LibreOffice 6.4 - Server Interno HR-PC02
```

### 3. Esposizione Configurazione Staging & Correlazione Data Breach (`jq`)
```bash
$ curl -s http://localhost:8081/config.env.bak
APP_ENV=staging
DB_USER=newcomp_admin
DB_PASS=NewComp2026!Staging

$ curl -s http://localhost:8081/leak-sim.json | jq -c '.records[]'
{"email":"m.rossi@newcompany.it","pass_hint":"Summer2024!"}
{"email":"e.bianchi@newcompany.it","pass_hint":"Roma1990"}
```

## 🧠 Catena di Pivoting Ricostruita

```mermaid
flowchart LR
    A[Homepage :8080<br/>Commento HTML + robots.txt] -->|Path /backup-interni/| B[Note Migrazione<br/>URL Staging :8081]
    A -->|Pagina /team.html| C[Dipendenti & File<br/>sede-roma.png + PDF]
    C -->|ExifTool Forensics| D[Host Interni & GPS<br/>Workstation-DEV04 / HR-PC02]
    B -->|Accesso Diretto :8081| E[Leak Credenziali<br/>config.env.bak + Breach JSON]
    style A fill:#1e3a8a,color:#fff
    style B fill:#0f766e,color:#fff
    style C fill:#0369a1,color:#fff
    style D fill:#b45309,color:#fff
    style E fill:#b91c1c,color:#fff
```

## 🚀 Riproduci il Laboratorio in 30 Secondi

```bash
git clone https://github.com/michelabs01/osint-lab-part2.git
cd osint-lab-part2/newcompany-lab
./generate-assets.sh && docker compose up -d
```

## 📚 Documentazione Completa

| Modulo | File | Contenuto Operativo |
| :--- | :--- | :--- |
| **01. Setup & Metodologia** | [docs/01-setup-workstation.md](docs/01-setup-workstation.md) | Checklist OPSEC, comandi CLI reali (`crt.sh`, `dig`, `exiftool`) e Google Dorks aziendali. |
| **02. Walkthrough Completo** | [docs/02-investigation-walkthrough.md](docs/02-investigation-walkthrough.md) | Procedura dettagliata delle 5 fasi investigative e logica di pivoting. |
| **03. Executive Report** | [docs/03-executive-report-template.md](docs/03-executive-report-template.md) | Report formale per il CISO con Matrice dei Rischi e Piano di Remediation (P1–P3). |
| **04. Automazione Python** | [scripts/osint-recon.py](scripts/osint-recon.py) | Script Python standard-library per estrazione automatica di email, commenti HTML e check staging. |

## 📊 Sintesi Executive Report (Rischi & Remediation)

Estratto dal deliverable finale consegnato al CISO di **NewCompany S.r.l.** ([leggi il report integrale](docs/03-executive-report-template.md)):

| ID | Criticità Rilevata | Severità | Azione di Remediation (Priorità) |
| :--- | :--- | :--- | :--- |
| **OSINT-01** | Portale Staging (`:8081`) accessibile pubblicamente | **Critica** | **P1 (24h):** Isolare dietro VPN / IP Whitelisting o spegnere l'istanza. |
| **OSINT-02** | Credenziali DB esposte in `config.env.bak` | **Critica** | **P1 (24h):** Rimuovere i file `.bak` e ruotare immediatamente le password DB. |
| **OSINT-03** | Account dipendenti rilevati in Data Breach esterni | **Alta** | **P1 (48h):** Forzare reset password e imporre MFA su tutti gli accessi. |
| **OSINT-04** | Metadati EXIF/PDF con hostname interni e GPS sede | **Media** | **P3 (30gg):** Automatizzare lo stripping dei metadati (`exiftool -all=`) prima della pubblicazione. |
| **OSINT-05** | Commenti sorgente HTML e percorsi in `robots.txt` | **Bassa** | **P2 (7gg):** Rimuovere `/backup-interni/` e pulire i commenti in produzione. |
