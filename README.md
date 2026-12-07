<p align="center">
  <img src="icon.png" width="96" alt="define 앱 아이콘" />
</p>

<h1 align="center">define.</h1>

<p align="center"><b>우린 모두 각자의 정의가 있다</b></p>

<p align="center">
  사전 속 뜻 말고, 내가 직접 쓰는 나만의 단어 사전.<br/>
  <a href="https://apps.apple.com/kr/app/id6818921716">App Store에서 받기</a>
</p>

---

## 어떤 앱인가요

매일 단어 하나를 받고, 그 단어를 **내 말로 한 줄 정의**합니다.
"사랑이란 ___이다", "어른이란 ___이다"처럼요.

같은 단어도 시간이 지나면 다르게 쓰게 됩니다. define은 그 **생각의 변화**를 쌓아 두었다가,
몇 달 뒤 "그때의 나는 이렇게 생각했구나"를 다시 보여 줍니다.
일기처럼 무겁지 않고 메모처럼 가볍게, 그래도 다시 들춰 봤을 때 울림이 남도록 만들었습니다.

## 주요 기능

- **오늘의 단어** — 관심사에 맞춰 단어를 골라 주고, 원하는 단어를 직접 추가할 수도 있습니다.
- **나만의 단어장** — 쓴 정의가 단어별로 모입니다. 같은 단어를 다시 정의하면 **타임라인**으로 생각이 어떻게 바뀌었는지 보입니다.
- **광장** — 같은 단어를 다른 사람들은 어떻게 정의했는지 둘러보고 공감할 수 있습니다.
- **회상 대화** — 과거에 내가 쓴 정의들을 바탕으로, AI가 "그때의 나"가 되어 대화를 나눕니다.
- **연속 기록 · 달력** — 며칠째 쓰고 있는지, 어느 날 몇 개를 썼는지 달력으로 봅니다. 하루쯤 빠져도 7일에 한 번은 연속이 끊기지 않게 막아 줍니다.
- **잉크** — 출석·정의 쓰기·광고 시청으로 모으고, 회상 대화에 씁니다.
- **하루 한 줄 알림** — 원하는 시각에 한 줄 쓰기를 권해 드립니다.
- **로그인 없이 시작** — 기록은 폰에 먼저 저장되고, 이메일·카카오·Apple로 로그인하면 서버에 동기화됩니다.

## 기술 스택

| 영역 | 사용 기술 |
|---|---|
| 앱 | React Native · Expo (expo-router) · TypeScript · Zustand |
| 서버 | NestJS · Prisma · PostgreSQL |
| AI | OpenAI API (회상 대화) |
| 인프라 | AWS — CloudFront · API Gateway · ECS Fargate · RDS · S3 · SES |
| 배포 | EAS Build → App Store (TestFlight) |
| 광고·로그인 | Google AdMob(서버 확인 보상) · Kakao · Sign in with Apple |

## 폴더 구조

```
front/mobile   앱 (iOS · Android · 웹)
back           API 서버
docs           기획(PLANNING.md) · 개발 기록(DEVELOPMENT.md)
```

로컬 실행은 `./dev-web.sh`(웹) 또는 `./dev.sh`(폰) 한 번이면 DB·서버·앱이 함께 뜹니다. Docker가 필요합니다.

## 라이선스

[Apache License 2.0](LICENSE)
