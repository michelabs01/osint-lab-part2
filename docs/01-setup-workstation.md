# 🛠️ Modulo 01 — Setup Workstation, OPSEC & Comandi Reali

In un contesto aziendale (CTI / Red Teaming / Audit di esposizione), la postazione dell'analista deve garantire **isolamento**, **tracciabilità delle prove** e **zero interferenze** verso i sistemi del cliente.

## 1. Preparazione Ambiente Ubuntu (Light Setup)

Per svolgere questo laboratorio e gran parte delle attività di ricognizione passiva bastano pochi pacchetti leggerezza:

```bash
sudo apt update && sudo apt install -y curl jq exiftool dnsutils whois
```

## 2. Checklist OPSEC prima di un'indagine reale

* [ ] **Separazione del Browser:** Utilizzare un profilo browser dedicato (es. Firefox Multi-Account Containers) privo di account personali.
* [ ] **Mascheramento IP (se richiesto dal mandato):** Instradare il traffico attraverso una VPN aziendale dedicata o rete Tor per evitare che il SOC del cliente blocchi l'IP dell'analista.
* [ ] **Nessuna interazione attiva invasiva:** Evitare scansioni di porte aggressive (`nmap -A`), brute-force o login con credenziali trovate nei breach (fuori dal perimetro OSINT passivo).
* [ ] **Chain of Custody (Catena di Custodia):** Salvare ogni pagina web, header HTTP e documento scaricato con timestamp e hash SHA-256 (`sha256sum file`).

## 3. Comandi CLI Reali usati in Azienda

Ecco i comandi che un analista lancia quotidianamente su domini reali prima ancora di avviare tool complessi:

* **Ricerca sottodomini passiva tramite Certificate Transparency (`crt.sh`):**
  ```bash
  curl -s "https://crt.sh" | jq -r '.[].name_value' | sort -u
  ```
* **Verifica record DNS, server mail (MX) e policy anti-spoofing (SPF/DMARC):**
  ```bash
  dig +short esempio-azienda.it MX
  dig +short esempio-azienda.it TXT
  ```
* **Analisi header di sicurezza HTTP senza scaricare la pagina:**
  ```bash
  curl -I -s https://esempio-azienda.it | grep -iE "server|x-powered-by|strict-transport|x-frame"
  ```
* **Estrazione rapida metadati da tutti i PDF e immagini in una cartella:**
  ```bash
  exiftool -Author -Creator -Producer -GPSPosition -CreateDate *.pdf *.png *.jpg
  ```

## 4. Google Dorks Aziendali (Passive Discovery)

| Obiettivo | Query Google Dork | Cosa rivela |
| :--- | :--- | :--- |
| **Documenti interni esposti** | `site:azienda.it filetype:pdf OR filetype:xlsx OR filetype:docx` | Bilanci, organigrammi, manuali tecnici con nomi utenti interni. |
| **Ambienti di test/sviluppo** | `site:*.azienda.it -www` | Sottodomini come `dev.`, `staging.`, `test.`, `vpn.`, `mail.`. |
| **File di configurazione / backup** | `site:azienda.it ext:env OR ext:bak OR ext:log OR ext:sql` | Credenziali DB, chiavi API, log di errore con percorsi server. |
| **Directory Listing aperti** | `site:azienda.it intitle:"index of /"` | Cartelle web navigabili senza pagina indice. |
