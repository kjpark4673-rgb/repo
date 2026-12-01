# 12/1(Day 27)을 끝낸 시험용 폴더 (12/2 이후 가이드 시험의 출발점)

> 12/1에 만들었어요. 학생 이름, 학생 작업물은 들어 있지 않아요. 시험 전용이에요.

## 왜 있나요

`../day26_end/`와 같은 까닭이에요. 시험 폴더는 그 세션의 임시 폴더라 새 창에는 없어서, Day 27 가이드 2차 시험(`classroom/tests/day27-test-results.md`)을 돌린 폴더를 여기에 뒀어요. 모두 발행본 Day 27과 같은 상자로 돌렸어요.

## 폴더

| 이름 | 직무 · 회사 | 출발 | 12/1에 지난 길 | 끝난 상태 |
|---|---|---|---|---|
| `fx_ops` | 운영 매니저 · 예시 교육센터(가상) | day26_end/fx_ops | P0 → P24(묻고 싶은 것 "수료 위험 인원 상담을 누가 맡을지") → P25 → AI 버튼(기준 사실: 일정표(예시) 수료식 날짜·장소) → P26(사실 확인 했음) | report_1201.md·html(**가이드 맨 앞 예시 카드의 출처**), promo_1201.md(수료 안내 문자), check_log.csv 한 줄(고쳐서 다시 · ✓ · 있음) |
| `fx_md` | MD · 라라스윗 | day26_end/fx_md | P0 → P24 → P25 → AI 버튼 → P26 → 막히면 5번 한 줄(f28) | 보고, 기획전 문구, check_log.csv(고쳐서 다시 · ✗ 확인 전 · 없음) |
| `fx_tech` | 데이터 분석가 · 컬리 (큰 모델) | day26_end/fx_tech | P0 → P24 → P25(제안 번호 2) → 확인 글(버튼이 보고 요약을 확인하는 버튼이라) → P26 | promo_1201.md 맨 아래 "버튼 없을 때 확인 글" |
| `fx_firstrun` | 콘텐츠 마케터 · 라네즈 | day26_end/fx_firstrun(11/30 1회차) | P0 → 아침 한 줄 "이번 주 리서치해줘" → P24 → P25 → 확인 글(버튼 없음) → P26 | research.csv 12/1 줄(바뀐 것 0), 보고(제안 1줄), check_log.csv(보류) |
| `fx_content` | 콘텐츠 마케터 · 라네즈 | day26_end/fx_content(예전 모양 changes) | P0 → P24 → P25 → AI 버튼 → P26 | 보고와 광고 문구, check_log.csv |
| `fx_absent` | MD · 라라스윗(11/30 결석 흉내) | day26_end/fx_md에서 changes_1130.md·html을 _gone_으로 바꿈 | P0 → 아침 한 줄 → P24(견준 날짜 11/30 → 12/1) → P25 → AI 버튼 → P26 | 보고, check_log.csv(고쳐서 다시 · ✓ · 없음) |
| `fx_tour`·`fx_popup`·`fx_ops_adv` | 심화 3갈래 | day26_end의 같은 이름 | 심화 카드(hs → 심화 A → (빨간펜) → B → C) | insight.html 둘째 판, insight_1130.html, insight_test_1201.md(점수 빵투어 3 → 4, 팝업 3 → 4, 국비 운영 3 → 3), 국비 운영은 report_1201.md도 |

## 저장소에 두면서 뺀 것과 바꾼 것

- 시험기가 쓴 임시 폴더(`tmp/`)는 뺐어요.
- `CLAUDE.md`는 `_CLAUDE.md`, `.claude`는 `_claude`로 이름을 바꿔 뒀어요. `restore.sh`가 되돌려요.
- 아티팩트 발행은 시험기에서 허락할 수 없어서 "보고 링크:" 줄은 "발행 못 함: …"이에요.
- AI 버튼 판정은 시험기가 화면의 틀(aic-prompt)에 홍보 글과 기준 사실을 넣어 만든 글을 빈 폴더의 새 대화에 보내 받은 것이에요(학생은 claude.ai·ChatGPT 새 채팅).
- 시각은 시험을 돌린 컴퓨터의 시계(UTC)라 수업 시각과 달라요. research.csv의 값은 검색 요약이라 틀린 곳이 있을 수 있어요.

## 쓰는 법

```bash
classroom/tests/fixtures/day27_end/restore.sh fx_ops /경로/시험폴더/fx_ops
cd /경로/시험폴더/fx_ops && python3 <저장소>/classroom/tools/runchain.py <새 가이드.html> . ../결과.json p00 ...
```
