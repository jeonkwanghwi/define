#!/bin/bash
# 매일 DB 덤프 → S3(define-backups-…/lightsail/, 30일 뒤 자동 삭제). cron: 매일 04:10 KST
set -euo pipefail
cd /opt/define
# .env 전체를 source하면 안 된다(Apple 키 값에 공백) — AWS 자격만 골라 읽는다.
export $(grep -E '^(AWS_ACCESS_KEY_ID|AWS_SECRET_ACCESS_KEY|AWS_REGION)=' .env | xargs)
F=/tmp/define-$(date +%Y%m%d-%H%M).sql.gz
docker compose exec -T db pg_dump -U define --no-owner --no-acl define | gzip > "$F"
aws s3 cp "$F" "s3://define-backups-993232132996/lightsail/$(basename "$F")" --only-show-errors
rm -f "$F"
echo "backup ok $(date)"
