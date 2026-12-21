# ELK Project (Group of 3)

- **Person 1 (Core Stack & Storage):** Elasticsearch + Kibana (`docker-compose.yml`, verification logs, offline image archives).
- **Person 2 (Pipeline & Ingestion):** Logstash configs in `logstash/pipeline/`.
- **Person 3 (Sources, Shipping & QA):** Shippers/generators in `shippers/`, Kibana alerts, final report.

## Endpoints (Local / Handoff)
- Elasticsearch: `http://elasticsearch:9200` (host `localhost:9200`)
- Kibana: `http://localhost:5601`
- Expected index pattern: `lab-logs-*`
