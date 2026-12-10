<div align="center">

# 🛡️ VulnRadar

**Know the vulnerability. Understand the risk.**

Vulnerability intelligence and threat monitoring for developers and small teams.

![Status: Planning](https://img.shields.io/badge/status-planning-64748B?style=flat-square)
![Focus: Vulnerability Intelligence](https://img.shields.io/badge/focus-vulnerability_intelligence-0F766E?style=flat-square)

**Planned stack**

![Java](https://img.shields.io/badge/Java-ED8B00?style=flat-square)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-6DB33F?style=flat-square&logo=springboot&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![React](https://img.shields.io/badge/React-20232A?style=flat-square&logo=react&logoColor=61DAFB)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)

[Overview](#overview) · [Getting started](#getting-started) · [MVP](#mvp) · [Architecture](#-planned-architecture) · [Roadmap](#roadmap)

</div>

---

## Overview

VulnRadar is a planned platform that brings vulnerability records, exploitation evidence, and security reports into one searchable dashboard. It aims to help developers understand which threats affect their software and what needs attention first.

## The problem

Vulnerability information is spread across databases, vendor advisories, and security research. A severity score alone does not explain whether a vulnerability is being exploited or affects a team's technology stack.

## Product value

Turn scattered security data into actionable context: what was discovered, how serious it is, whether exploitation is confirmed, and where to find the original evidence.

## Getting started

> The project is at an early stage. Docker Compose currently starts PostgreSQL, Keycloak, Mailpit and the `radarbe` backend.

### Prerequisites

- [Docker](https://docs.docker.com/get-started/get-docker/) daemon up and running
- `make`

### Setup

Clone the repository and create your local configuration file:

```bash
git clone https://github.com/szytambsky/VulnRadar.git
cd VulnRadar
cp .env.example .env
```

Open `.env` and populate the variables to run it [described below](#envexample-description).
Run all the commands in this guide from the `VulnRadar` folder.

### `.env.example` description

| Variable | Description |
| --- | --- |
| `VULNCHECK_API_TOKEN` | VulnCheck API token |
| `POSTGRES_DB` | Default database use `postgres` |
| `POSTGRES_USER` | Database admin user use `postgres` |
| `POSTGRES_PASSWORD` | Database password |
| `RADARBE_DB_PASSWORD` | Password for the `radarbe` database |
| `CVE_INGESTOR_DB_PASSWORD` | Password for the `cve_ingestor` database |
| `KEYCLOAK_DB_PASSWORD` | Password for the `keycloak` database |
| `KEYCLOAK_ADMIN_USER` | Keycloak admin user |
| `KEYCLOAK_ADMIN_PASSWORD` | Keycloak admin password |

Use a different password for each database, with letters and digits only. Database settings are applied only on the first start, when the PostgreSQL volume is empty.

### Make

| Command | What it does |
| --- | --- |
| `make check` | Validates the Docker Compose file |
| `make up` | Builds images and starts everything in the background |
| `make down` | Stops and removes the containers; database data is kept |

Start the application:
```bash
make up
```

Log in to radarbe database
```bash
docker compose --env-file .env -f infra/docker-compose.yml exec postgres psql -U radarbe -d radarbe
```

To test shedlock and fallback after creating schedlock table from /radarbe lunch:
```bash
set -a; source ../.env; set +a; ./gradlew bootRun
```

Once the containers are running, open:

| Service | Address |
| --- | --- |
| `radarbe` | http://localhost:8080 |
| Keycloak admin console | http://localhost:8081 |
| Mailpit inbox | http://localhost:8025 |

## MVP

- Synchronize CVE records from NVD.
- Enrich records with FIRST EPSS scores and CISA KEV entries.
- Browse and filter vulnerabilities by publication date, severity, and known exploitation.
- Show a vulnerability details page with affected products, scores, and source links.
- Subscribe to updates for selected products and receive notifications about new vulnerabilities or confirmed exploitation.

## Data sources

| Source | Purpose |
| --- | --- |
| [NVD](https://nvd.nist.gov/developers/vulnerabilities) | CVE descriptions, severity scores, affected products, and references |
| [FIRST EPSS](https://www.first.org/epss/api) | Estimated probability of exploitation |
| [CISA KEV](https://www.cisa.gov/known-exploited-vulnerabilities-catalog) | Vulnerabilities known to be exploited in the wild |

Preserve source links and synchronization timestamps. Repeated imports should update existing records without creating duplicate vulnerabilities or notifications.

## 🏗️ Planned architecture

Start with a modular Spring Boot backend, PostgreSQL, and a React dashboard. Separate ingestion, enrichment, search, subscriptions, and notifications within the backend.

```text
NVD / EPSS / CISA KEV → Ingestion → Enrichment → PostgreSQL
                                                  ├→ API → React dashboard
                                                  └→ Subscriptions → Notifications
```

Apache Kafka and independently deployed services are possible later steps as processing needs grow.

## Roadmap

- Correlate CVEs with vendor advisories and security reports through references, RSS, and APIs.
- Match vulnerabilities against specific dependency versions and imported SBOMs.
- Add vulnerability timelines, risk prioritization, and Elasticsearch search.
- Explore AI-assisted report analysis with traceable sources and discovery attribution where evidence is available.
- Extend access through GitHub integration, an IntelliJ plugin, and an MCP server.

The project is at the planning stage; the features and architecture above describe the intended direction.
