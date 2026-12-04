# demo-infrahub

Private demo-kopie van [opsmill/infrahub](https://github.com/opsmill/infrahub), tag `infrahub-v1.12.5`.
Upstream-history is behouden; de aanpassingen staan in de branch `demo`. Voor de demo is alleen
`docker-compose.yml` uit upstream nodig (images van `registry.opsmill.io`), er wordt niets gebouwd.

## Starten

```sh
./setup.sh          # eerste keer: maakt .env met secrets en start
docker compose stop # pauzeren (data blijft)
docker compose up -d
docker compose down -v  # alles weg, incl. data
```

- https://infrahub-server.infrahub.orb.local (OrbStack) of http://localhost:8001
- Login: `admin` / `admin` (demo, alleen op localhost)

## Verschillen met upstream

| Bestand | Waarom |
|---|---|
| `docker-compose.demo.yml` | UI/API op `127.0.0.1:8001` (8000 is NetBox); Neo4j- en RabbitMQ-poorten niet naar buiten |
| `.env.example` | Laadt de demo-laag via `COMPOSE_FILE`; analytics en telemetrie uit; admin/admin; overige secrets leeg |
| `setup.sh` | Genereert `.env` met willekeurige interne secrets en start de stack |

Upstream zet standaard publieke voorbeeld-tokens en -wachtwoorden; die worden hier vervangen.
`.env` staat niet in git (upstream `.gitignore`: `*.env`).

## Upstream bijwerken

```sh
git fetch upstream --tags && git rebase infrahub-v<nieuwe-versie>
```
