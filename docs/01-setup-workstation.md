# 🛠️ Modulo 01 — Setup Leggero Workstation (Ubuntu)

Per eseguire questo laboratorio non servono distribuzioni pesanti: è sufficiente un'installazione standard di **Ubuntu** (o WSL2) con meno di 100 MB di pacchetti aggiuntivi.

## 📦 Dipendenze Essenziali

* **Docker & Docker Compose:** per eseguire i container isolati di **NewCompany S.r.l.** (`~40 MB`).
* **ExifTool:** per estrarre metadati nascosti da immagini e documenti PDF (`~15 MB`).
* **Curl & JQ:** per interrogare pagine web, header HTTP e API JSON da terminale (`~5 MB`).

```bash
sudo apt update && sudo apt install -y curl jq exiftool
```

## 🛡️ Regole OPSEC nel Laboratorio
1. **Isolamento:** L'intero target gira in locale (`localhost:8080` e `8081`) senza generare traffico verso reti esterne.
2. **Pulizia:** Al termine dell'esercitazione, arresta i container con `docker compose down`.
