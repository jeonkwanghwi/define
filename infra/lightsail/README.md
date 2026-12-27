# define 운영 서버 (Lightsail)

2026-12-27부터 운영 API는 **Lightsail 서버 1대**(서울, `micro_3_0` 1GB RAM, 월 $7)에서 돈다.
그 전의 AWS 구조(API Gateway → VPC Link → ECS Fargate → RDS)는 월 ~$40이라 사용자 규모에 비해 과해서 옮겼다.

```
앱 ─ CloudFront(/api*) ─ api-origin.defineink.com (Caddy: HTTPS·프록시) ─ api(NestJS) ─ db(Postgres 16)
                  └─ 기본(*) ─ S3 (웹·약관·app-ads.txt)
```

- **앱 수정 없이 이사했다**: 앱의 API 주소(CloudFront)는 그대로이고, CloudFront의 `/api` 오리진만 이 서버로 바꿨다.
- **CloudFront만 받는다**: CloudFront가 비밀 헤더 `x-origin-secret`을 붙이고 서버가 없는 요청을 거절한다(`/api/health`만 예외).
- **사용자 IP**: Caddy가 X-Forwarded-For를 지우지 않고 덧붙여서(`trusted_proxies`), 서버의 `trust proxy 2`가 사용자 IP를 고른다. 위조할 수 있는 옛 헤더 `X-Cf-Forwarded-For`는 Caddy가 지운다.
- **자동 재시작**: 세 컨테이너 모두 `restart: unless-stopped`(서버 재부팅 후에도 다시 뜬다).
- **백업**: 매일 04:10(KST) `backup.sh`가 pg_dump를 S3 `define-backups-993232132996/lightsail/`에 올린다(30일 뒤 자동 삭제).
- **비밀값**: 서버의 `/opt/define/.env`에만 있다(레포 금지). 원본은 SSM `/define/staging/*`. AWS 키는 IAM 사용자 `define-lightsail`(SES 발송·ECR 읽기·백업 쓰기만).

## 자주 쓰는 명령

| 하려는 일 | 명령 |
|---|---|
| 배포 | `bash infra/lightsail/deploy.sh` (맥에서) |
| 접속 | `ssh -i ~/.ssh/define-lightsail.pem ubuntu@api-origin.defineink.com` (방화벽: 내 IP만 22번 허용) |
| 로그 | `cd /opt/define && docker compose logs api --since 10m` |
| 상태 | `docker compose ps` |
| DB 접속 | `docker compose exec db psql -U define define` |
| 백업에서 되살리기 | `gunzip -c 파일.sql.gz \| docker compose exec -T db psql -U define -d define` (빈 DB에) |

## 주의

- 서버가 1대라 **배포할 때 수십 초 끊긴다**. 기계 자체가 고장 나면 새 인스턴스에 이 폴더 + `.env` + 최신 백업으로 되살린다.
- 내 IP가 바뀌면 Lightsail 방화벽의 22번 허용 IP를 바꿔야 접속된다.
