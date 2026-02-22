# Tor Onion Service — Docker

A static website hosted as a Tor v3 Onion Service, fully dockerized

---

## Usage

```bash
docker-compose up --build
```

Watch the logs — your `.onion` address prints automatically when ready:

```text
==========================================
Onion address ready!
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.onion
==========================================
```

Open it in [Tor Browser](https://www.torproject.org/download/).

---

## Project Structure

```text
.
├── docker-compose.yml
├── tor/
│   ├── Dockerfile
│   ├── torrc          # HiddenService config
│   └── entrypoint.sh  # Prints onion address on startup
└── website/
    └── index.html     # Static site served by nginx
```

---

## !!! Notes

- The onion keypair is persisted in a Docker volume (`tor_data`). your address stays the same across restarts
- To reset and get a new address:

  ```bash
  docker-compose down -v
  ```

- To update the website, edit `website/index.html` and run:

  ```bash
  docker-compose restart nginx
  ```

---
