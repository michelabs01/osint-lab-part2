# 📄 Modulo 03 — OSINT Executive Report (Template)

**Cliente:** NewCompany S.r.l.  
**Data Assessment:** Dicembre 2026  
**Classificazione:** RISERVATO — Uso Interno  

---

## 1. Executive Summary
L'attività di Open Source Intelligence (OSINT) passiva ha evidenziato **5 criticità principali** legate all'esposizione involontaria di ambienti di test, metadati nei documenti pubblici e riutilizzo di credenziali aziendali su piattaforme esterne.

## 2. Matrice dei Rischi Rilevati

| ID | Finding | Impatto | Severità | Asset Coinvolto |
| :--- | :--- | :--- | :--- | :--- |
| **OSINT-01** | Portale di Staging non protetto | Accesso a file di configurazione | **Critica** | `localhost:8081` |
| **OSINT-02** | Esposizione credenziali DB (`config.env.bak`) | Compromissione database di test | **Critica** | `/config.env.bak` |
| **OSINT-03** | Credenziali dipendenti in Data Breach | Rischio Credential Stuffing | **Alta** | `m.rossi@newcompany.it` |
| **OSINT-04** | Metadati EXIF/PDF non rimossi | Leak nomi host e geolocalizzazione | **Media** | `sede-roma.png`, `report-2025.pdf` |
| **OSINT-05** | Commenti HTML e `robots.txt` verbosi | Mappatura percorsi interni | **Bassa** | `index.html`, `robots.txt` |

---

## 3. Piano di Remediation Prioritario
* **Breve termine (0-7 giorni):** Disattivare o isolare dietro VPN il server di staging (`8081`); forzare il reset delle password per gli account coinvolti nel breach.
* **Medio termine (7-30 giorni):** Integrare nella pipeline di pubblicazione una procedura automatica di rimozione metadati (`exiftool -all=`) per tutti i media e PDF pubblici.
* **Lungo termine (30+ giorni):** Attivare l'autenticazione multi-fattore (MFA) su tutti i servizi aziendali e introdurre sessioni periodiche di awareness per il team di sviluppo.
