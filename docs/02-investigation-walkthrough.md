# 🕵️ Modulo 02 — Investigazione Operativa su NewCompany S.r.l.

## 📋 Mandato dell'Analista (Scope of Work)
Il CISO di **NewCompany S.r.l.** ha richiesto una valutazione OSINT passiva del perimetro esterno dell'azienda (`http://localhost:8080`) per verificare quali informazioni riservate, asset dimenticati o vettori di attacco siano visibili a un osservatore esterno.

---

## Fase 1: Web Recon & Source Code Leak

* **Obiettivo Aziendale:** Individuare tecnologie, percorsi non indicizzati e note lasciate dagli sviluppatori nel codice sorgente.
* **Comandi da eseguire:**
  ```bash
  curl -s http://localhost:8080
  curl -s http://localhost:8080/robots.txt
  curl -s http://localhost:8080/backup-interni/note-migrazione.txt
  ```
* **Output atteso:**
  ```text
  <!-- TODO Marco: ricordare di rimuovere il vecchio server di test sulla porta 8081! -->
  Disallow: /backup-interni/
  Migrazione completata. Vecchio portale staging su http://localhost:8081 (/config.env.bak)
  ```
* **Logica di Pivoting:** Il commento HTML rivela il nome di uno sviluppatore (*Marco*) e una porta non standard (`8081`). Il file `robots.txt`, invece di proteggere la cartella `/backup-interni/`, ne segnala l'esistenza all'analista, confermando l'URL del server di staging e il percorso `/config.env.bak`.

---

## Fase 2: People OSINT & Naming Convention

* **Obiettivo Aziendale:** Mappare i dipendenti chiave, dedurre lo schema delle email aziendali e individuare profili social o repository pubblici collegati.
* **Comandi da eseguire:**
  ```bash
  curl -s http://localhost:8080/team.html
  ```
* **Output atteso:**
  ```text
  Marco Rossi - DevOps (m.rossi@newcompany.it | @mrossi-dev99)
  Elena Bianchi - HR (e.bianchi@newcompany.it)
  ```
* **Logica di Pivoting:** Si ricava la convenzione email aziendale (`iniziale.cognome@newcompany.it`) e l'handle GitHub `@mrossi-dev99` del Lead DevOps (target primario per cercare chiavi API o codice aziendale caricato per errore su repository personali).

---

## Fase 3: Document & Image Forensics (Metadati EXIF/PDF)

* **Obiettivo Aziendale:** Estrarre informazioni sull'infrastruttura interna (nomi host, software usati, percorsi di rete) e sulla posizione fisica dai file pubblicati sul sito.
* **Comandi da eseguire:**
  ```bash
  mkdir -p /tmp/osint-evidence && cd /tmp/osint-evidence
  curl -sO http://localhost:8080/docs/sede-roma.png
  curl -sO http://localhost:8080/docs/report-2025.pdf
  exiftool -Author -Creator -Software -GPSPosition sede-roma.png report-2025.pdf
  ```
* **Output atteso:**
  ```text
  ======== sede-roma.png
  Author   : Marco Rossi (Workstation-DEV04)
  Software : Adobe Photoshop 22.4 (Windows 10)
  GPS Position : 41 deg 50' 1.68" N, 12 deg 28' 14.16" E
  ======== report-2025.pdf
  Author   : e.bianchi
  Creator  : LibreOffice 6.4 - Server Interno HR-PC02
  ```
* **Logica di Pivoting:** L'analista ottiene la nomenclatura interna delle macchine (`Workstation-DEV04`, `HR-PC02`), i sistemi operativi/software in uso (utile per valutare vulnerabilità note) e le coordinate GPS esatte della sede operativa (Roma EUR).

---

## Fase 4: Shadow IT & Portale Staging Esposto

* **Obiettivo Aziendale:** Verificare se l'ambiente di pre-produzione individuato nella Fase 1 espone dati sensibili o configurazioni di infrastruttura.
* **Comandi da eseguire:**
  ```bash
  curl -s http://localhost:8081/config.env.bak
  ```
* **Output atteso:**
  ```text
  APP_ENV=staging
  DB_USER=newcomp_admin
  DB_PASS=NewComp2026!Staging
  ```
* **Logica di Pivoting:** Un ambiente di test non protetto espone in chiaro le credenziali del database. Nelle aziende reali, spesso gli ambienti di staging condividono la stessa rete o lo stesso pattern di password degli ambienti di produzione.

---

## Fase 5: Credential & Breach Correlation

* **Obiettivo Aziendale:** Verificare se gli indirizzi email raccolti nella Fase 2 compaiono in data breach pubblici di terze parti.
* **Comandi da eseguire:**
  ```bash
  curl -s http://localhost:8081/leak-sim.json | jq '.'
  ```
* **Output atteso:**
  ```json
  {
    "records": [
      { "email": "m.rossi@newcompany.it", "pass_hint": "Summer2024!" },
      { "email": "e.bianchi@newcompany.it", "pass_hint": "Roma1990" }
    ]
  }
  ```
* **Conclusione Investigativa:** L'uso di password stagionali o legate alla città di residenza (`Summer2024!`, `Roma1990`) aumenta drasticamente il rischio di **Credential Stuffing** contro la VPN aziendale o la webmail.
