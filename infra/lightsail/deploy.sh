#!/bin/bash
# define API 배포 (Lightsail). 맥에서 실행: bash infra/lightsail/deploy.sh
#   1) 이미지 빌드(amd64) → ECR 푸시  2) 서버 .env의 API_IMAGE를 새 digest로  3) 서버에서 받아 api만 재시작
# 재시작하는 동안 수십 초 API가 끊긴다(서버 1대 — 앱은 쓴 글을 폰에 두었다 다시 올린다).
set -euo pipefail
export PATH="$HOME/.docker/bin:$PATH"
cd "$(dirname "$0")/../../back"
ACC=993232132996.dkr.ecr.ap-northeast-2.amazonaws.com; REPO=$ACC/define-api; R=ap-northeast-2
KEY=~/.ssh/define-lightsail.pem; HOST=ubuntu@api-origin.defineink.com
docker info >/dev/null 2>&1 || { open -a Docker; echo "Docker 시작 대기..."; until docker info >/dev/null 2>&1; do sleep 3; done; }
aws ecr get-login-password --region $R | docker login --username AWS --password-stdin $ACC
docker build --platform linux/amd64 -t "$REPO:latest" .
docker push "$REPO:latest"
DIGEST=$(aws ecr describe-images --region $R --repository-name define-api --image-ids imageTag=latest --query 'imageDetails[0].imageDigest' --output text)
IMG="$REPO@$DIGEST"
ssh -i "$KEY" "$HOST" "set -e; cd /opt/define
  sed -i 's#^API_IMAGE=.*#API_IMAGE=$IMG#' .env
  export \$(grep -E '^(AWS_ACCESS_KEY_ID|AWS_SECRET_ACCESS_KEY|AWS_REGION)=' .env | xargs)
  aws ecr get-login-password --region $R | docker login --username AWS --password-stdin $ACC >/dev/null
  docker compose pull api -q && docker compose up -d api
  for i in \$(seq 1 30); do docker compose exec -T api node -e \"fetch('http://localhost:3000/api/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))\" 2>/dev/null && break; sleep 3; done
  docker image prune -f >/dev/null"
echo "배포 완료: $IMG"
curl -s -o /dev/null -w "https://d2kejc3sjm91mt.cloudfront.net/api/health → %{http_code}\n" https://d2kejc3sjm91mt.cloudfront.net/api/health
