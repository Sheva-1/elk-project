#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
OUT=logstash/test

echo "1/5 Config test"
docker compose run --rm --no-deps logstash logstash -t -f /usr/share/logstash/pipeline/logstash.conf 2>&1 | tee $OUT/config-test.txt

echo "2/5 Start Elasticsearch and Logstash"
docker compose up -d elasticsearch
docker compose up -d --force-recreate logstash
for i in $(seq 1 60); do
  docker compose logs logstash 2>&1 | grep "Pipelines running" >/dev/null && break
  [ "$i" = 60 ] && { echo "Logstash did not start"; exit 1; }
  sleep 3
done

echo "3/5 Install index template"
curl -fsS -X PUT http://localhost:9200/_index_template/lab-logs -H 'Content-Type: application/json' -d @logstash/template/lab-logs-template.json
echo

echo "4/5 Send sample logs"
nc -q 5 localhost 50000 < $OUT/sample.log
sleep 10
docker compose logs logstash > $OUT/parsed-output.txt

echo "5/5 Save indexed events"
curl -fsS -X POST 'http://localhost:9200/lab-logs-*/_refresh' >/dev/null
curl -fsS 'http://localhost:9200/lab-logs-*/_search?pretty&size=20' | tee $OUT/indexed.json
echo "DONE"
