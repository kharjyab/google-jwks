# google-jwks

A mirror of Google's public ID-token signing keys (`https://www.googleapis.com/oauth2/v3/certs`) for servers that Google refuses to serve directly.

- `certs.json` is rewritten by a scheduled GitHub Action every 3 hours, and only when the keys changed.
- The Action validates the response (RSA, RS256, key ids and moduli present) before it publishes anything.
- Consumers read `https://raw.githubusercontent.com/kharjyab/google-jwks/main/certs.json`.

Only public keys live here. Whoever can push to this repository can change which keys the consumers trust, so keep write access as tight as the application repositories.
