# 🔍 OSINT Lab — Parte 2: Hands-On Lab & Simulazione Aziendale

Laboratorio pratico di **Open Source Intelligence (OSINT)** basato su container Docker isolati. Questo repository prosegue il percorso avviato in [osint-lab-part1](https://github.com/michelabs01/osint-lab-part1), passando dalla teoria all'investigazione operativa su un target aziendale simulato (**NewCompany S.r.l.**).

## 🏗️ Architettura del Laboratorio

```mermaid
flowchart LR
    A[Analista OSINT<br/>Ubuntu Workstation] -->|HTTP :8080| B[Sito Pubblico<br/>NewCompany S.r.l.]
    A -->|HTTP :8081| C[Portale Staging<br/>Pre-Produzione Esposta]
    B --> D[Metadati EXIF / PDF<br/>& Commenti Sorgente]
    C --> E[Config .env.bak<br/>& Simulazione Breach]
    style A fill:#1e3a8a,color:#fff
    style B fill:#0f766e,color:#fff
    style C fill:#b91c1c,color:#fff
```

## 🚀 Avvio Rapido (Quick Start)

1. **Genera gli asset con metadati (EXIF/PDF):**
   ```bash
   cd newcompany-lab && ./generate-assets.sh
   ```
2. **Avvia l'infrastruttura aziendale simulata:**
   ```bash
   docker compose up -d
   ```
3. **Target attivi in locale:**
   * Sito istituzionale: `http://localhost:8080`
   * Ambiente di test (da scoprire durante l'analisi): `http://localhost:8081`

## 📚 Moduli del Laboratorio

| Modulo | File | Contenuto |
| :--- | :--- | :--- |
| **01. Setup Workstation** | `docs/01-setup-workstation.md` | Preparazione leggera dell'ambiente Ubuntu e tool CLI essenziali. |
| **02. Walkthrough Indagine** | `docs/02-investigation-walkthrough.md` | Mandato investigativo su **NewCompany S.r.l.** e soluzioni delle 5 sfide OSINT. |

| **03. Executive Report** | `docs/03-executive-report-template.md` | Modello professionale di reportistica finale per la consegna al cliente/CISO. |
