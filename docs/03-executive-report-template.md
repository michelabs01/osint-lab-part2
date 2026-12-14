# 📄 Modulo 03 — OSINT Threat Assessment Report (Template Aziendale)

**Cliente:** NewCompany S.r.l.  
**Committente:** CISO / Direzione IT Security  
**Tipologia Attività:** Passive OSINT & External Digital Footprint Assessment  
**Classificazione:** RISERVATO — Uso Interno  

---

## 1. Executive Summary
Su incarico di **NewCompany S.r.l.**, è stata condotta un'analisi di Open Source Intelligence (OSINT) passiva finalizzata a valutare il livello di esposizione informativa dell'azienda su Internet.

L'indagine ha evidenziato un **livello di rischio COMPLESSIVO ALTO**. Senza effettuare alcuna attività invasiva sui sistemi, è stato possibile ricostruire la struttura dei nomi host interni, individuare un ambiente di pre-produzione esposto pubblicamente con credenziali di database in chiaro e rilevare la presenza di account aziendali all'interno di data breach esterni.

## 2. Sintesi dei Risultati (Finding Matrix)

| ID | Titolo Finding | Severità | Vettore / Asset | Impatto sul Business |
| :--- | :--- | :--- | :--- | :--- |
| **OSINT-01** | Esposizione portale Staging senza autenticazione | **Critica** | `http://localhost:8081` | Accesso non autorizzato ad ambienti di test e API interne. |
| **OSINT-02** | File di configurazione `.env.bak` accessibile | **Critica** | `/config.env.bak` (`:8081`) | Compromissione database (`newcomp_admin`) e movimento laterale. |
| **OSINT-03** | Account dipendenti compromessi in Data Breach | **Alta** | `m.rossi@`, `e.bianchi@` | Rischio elevato di *Credential Stuffing* su VPN/Webmail. |
| **OSINT-04** | Leak metadati tecnici e GPS in documenti pubblici | **Media** | `sede-roma.png`, `report-2025.pdf` | Mappatura nomi host interni (`Workstation-DEV04`, `HR-PC02`). |
| **OSINT-05** | Commenti sorgente e `robots.txt` informativi | **Bassa** | `index.html`, `robots.txt` | Enumerazione rapida di directory riservate (`/backup-interni/`). |

---

## 3. Evidenze Tecniche Raccolte (Chain of Evidence)
* **Infrastruttura Interna:** Rilevati hostname `Workstation-DEV04` (Windows 10, Adobe Photoshop 22.4) e `HR-PC02` (LibreOffice 6.4).
* **Geolocalizzazione:** Coordinate EXIF rilevate (`41.8338 N, 12.4706 E` — Roma EUR).
* **Esposizione Credenziali:** Password di staging rilevata in chiaro (`NewComp2026!Staging`) e pattern password deboli nei leak esterni (`Summer2024!`, `Roma1990`).

## 4. Piano di Remediation & Ownership

| Priorità | Azione Correttiva | Owner Aziendale | Tempistica |
| :--- | :--- | :--- | :--- |
| **P1 (Immediata)** | Disattivare l'accesso pubblico alla porta `8081` (Staging) o proteggerlo tramite VPN aziendale / IP Whitelisting e ruotare le credenziali DB. | **DevOps / Cloud Team** | Entro 24 ore |
| **P1 (Immediata)** | Forzare il reset delle password per gli account `m.rossi` ed `e.bianchi` e verificare l'attivazione dell'MFA su tutti i servizi esposti. | **IT Operations / Identity** | Entro 48 ore |
| **P2 (Breve Termine)** | Rimuovere la directory `/backup-interni/` dal web server di produzione ed eliminare i commenti HTML di sviluppo. | **Web Development** | Entro 7 giorni |
| **P3 (Strutturale)** | Integrare una policy automatica di sanificazione metadati (`exiftool -all=`) prima della pubblicazione di documenti PDF e immagini sul sito istituzionale. | **Marketing / HR / IT Sec** | Entro 30 giorni |
