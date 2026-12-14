# 🔍 OSINT Lab — Parte 2: Investigazione Aziendale & Hands-On Lab

Laboratorio pratico di **Open Source Intelligence (OSINT)** pensato per replicare il flusso di lavoro reale di un analista Cyber Threat Intelligence (CTI) durante un audit di esposizione digitale (*External Attack Surface & Digital Footprint Assessment*).

Questo repository prosegue il percorso teorico avviato in **[osint-lab-part1](https://github.com/michelabs01/osint-lab-part1)**, applicando le tecniche di raccolta e correlazione su un target aziendale simulato e isolato tramite Docker (**NewCompany S.r.l.**).

## 🧠 Flusso Operativo dell'Analista OSINT

```mermaid
flowchart LR
    A[1. Ricognizione Web<br/>Sorgente & robots.txt] -->|Path & Commenti| B[2. People OSINT<br/>Team & Naming Email]
    B -->|File Scaricati| C[3. Metadata Forensics<br/>EXIF Foto & PDF]
    A -->|Porta 8081| D[4. Shadow IT<br/>Staging & .env.bak]
    B & D -->|Email + Leak| E[5. Breach Correlation<br/>Rischio Account Takeover]
    style A fill:#1e3a8a,color:#fff
    style B fill:#0f766e,color:#fff
    style C fill:#b45309,color:#fff
    style D fill:#b91c1c,color:#fff
    style E fill:#4c1d95,color:#fff
```

## 🏢 Dal Laboratorio al Mondo Reale

In un incarico reale presso un'azienda, l'analista non può eseguire scansioni invasive senza autorizzazione. Questo laboratorio riproduce **in sicurezza sul tuo PC** le 5 fonti più critiche di fuga dati riscontrate negli audit reali:

| Fase Investigativa | Nel Mondo Reale (Azienda Cliente) | Nel Lab (`NewCompany S.r.l.`) | Strumenti Utilizzati |
| :--- | :--- | :--- | :--- |
| **1. Web & Code Recon** | Analisi codice sorgente, file `robots.txt`, `sitemap.xml` e Google Dorks. | Ispezione HTML (`:8080`), commenti dev e directory `/backup-interni/`. | `curl`, `grep`, Browser DevTools |
| **2. People & Brand OSINT** | Ricerca dipendenti su LinkedIn/GitHub e deduzione formato email. | Analisi pagina `/team.html`, individuazione ruoli, handle GitHub e email. | `curl`,OSINT manuale, Correlazione |
| **3. Document & Image Forensics** | Estrazione metadati da bilanci PDF, brochure e foto ufficio pubbliche. | Analisi forense su `report-2025.pdf` e `sede-roma.png` (GPS e host interni). | `exiftool`, `strings` |
| **4. Shadow IT & Staging** | Ricerca sottodomini dimenticati (`dev.`, `staging.`) via Certificate Transparency (`crt.sh`). | Accesso al portale di pre-produzione (`:8081`) e lettura file `config.env.bak`. | `curl`, Analisi configurazioni |
| **5. Credential & Breach OSINT** | Verifica esposizione email aziendali in data breach storici (es. HaveIBeenPwned, DeHashed). | Incrocio email dipendenti con `leak-sim.json` per valutare riutilizzo password. | `jq`, Correlazione JSON |

## 🚀 Avvio Rapido del Laboratorio

```bash
cd newcompany-lab
./generate-assets.sh   # Genera PDF e PNG con metadati EXIF/XMP reali
docker compose up -d   # Avvia sito pubblico (:8080) e staging (:8081)
```

## 📚 Indice dei Moduli

| Modulo | Documento | Descrizione |
| :--- | :--- | :--- |
| **01. Setup & Metodologia** | `docs/01-setup-workstation.md` | Preparazione workstation Ubuntu, checklist OPSEC e comandi CLI reali. |
| **02. Walkthrough Indagine** | `docs/02-investigation-walkthrough.md` | Guida operativa passo-passo con comandi, output attesi e logica di pivoting. |
| **03. Executive Report** | `docs/03-executive-report-template.md` | Report finale completo pronto da consegnare al CISO / Management. |
