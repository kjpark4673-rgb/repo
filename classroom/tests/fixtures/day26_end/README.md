# 11/30(Day 26)을 끝낸 시험용 폴더 (12/1 이후 가이드 시험의 출발점)

> 11/29에 만들었어요. 학생 이름, 학생 작업물은 들어 있지 않아요. 시험 전용이에요.

## 왜 있나요

`../day25_end/`와 같은 까닭이에요. 시험 폴더는 그 세션의 임시 폴더라 새 창에는 없어서, Day 26 가이드 3차 시험(발행본과 상자 글이 같고, MVP 풀어 쓰기만 다름 · `classroom/tests/day26-test-results.md`)을 돌린 폴더를 여기에 뒀어요.

## 일곱 폴더

| 이름 | 직무 · 회사 | 입력 칸 | 11/30에 지난 길 | 끝난 상태 |
|---|---|---|---|---|
| `fx_md` | MD · 라라스윗 | 노트북 "윈도우" | P0 → P22 → P23 → A 카드(사람 확인) → B 면접 답 | research.csv에 2회차 15줄(이 환경에서는 지난 출처가 막혀 같음·확인 필요뿐), changes_1130.md 3줄이 모두 [확인 필요]에 "사람 확인" 표시, interview_1130.md |
| `fx_content` | 콘텐츠 마케터 · 라네즈 (작은 모델로 돌림) | 모두 비움 | P0 → 새 대화 "이번 주 리서치해줘" → P23 | 2회차 줄, changes_1130.md |
| `fx_ops` | 운영 매니저 · 예시 교육센터(가상) | 노트북 "맥 macOS 14 이하", 꼭 넣고 싶은 것 "문의 수" | records.csv에 11/24~11/28 기록 23줄을 더한 뒤(시트에서 새로 내려받은 것처럼) P0 → P22 → P23 → A 카드 | changes_1130.md 3줄(문의 10 → 7, 수료 문의 NEW, 미처리 3 → 5), 사람 확인 3줄 맞음. **가이드 맨 앞 예시 카드의 출처**(changes_1130_v1.html이 A 카드 전) |
| `fx_tech` | 데이터 분석가 · 컬리 (큰 모델로 돌림) | 노트북 "맥 macOS 15 이상" | P0 → P22 → P23 → 막히면 4번(상태 다시 견주기) | 새 소식 NEW가 잡힌 2회차, changes_1130.md |
| `fx_firstrun` | 콘텐츠 마케터 · 라네즈 | 모두 비움 | `day23_end/fx_content`에서 리서치 스킬과 research.csv를 지운 뒤 P0 → rs(스킬 만들기, 1회차) → P23 | 스킬과 1회차 research.csv(모두 NEW), changes_1130.md 맨 위 "1회차 · …" |
| `fx_tour` | 상품기획 · 예시 빵투어(가상) | 없음(심화 상자용) | 시험용으로 지은 폴더: 비교표 mvp.html, research.csv 두 번(11/22·11/30), changes_1130.md | 심화 1~4 시험 출발점. run_log.md의 "바뀜 4"는 표(바뀜 5)와 일부러 다르게 둠 |
| `fx_popup` | 팝업 기획 신입 · 예시 캐릭터 스토어(가상) | 없음(심화 상자용) | 시험용으로 지은 폴더: IP 점수표 ip_scores.csv 두 주(보류 칸 포함), mvp.html, changes_1130.md | 심화 1~4 시험 출발점 |

폴더마다 `day25_end`(또는 `day23_end`)의 파일에 더해 이 파일들이 있어요: 바뀐 `_CLAUDE.md`(오늘 규칙 "11/30 두 번째 리서치", "내 노트북:" 줄, "바뀐 것 링크:" 줄), 줄이 더해진 `research.csv` 또는 `records.csv`와 `run_log.md`, 다시 만든 `weekly.html`(+ `weekly_v번호.html`), `changes_1130.md`·`changes_1130.html`, `decisions.md`.

## 저장소에 두면서 뺀 것과 바꾼 것

- 시험기가 쓴 임시 폴더(`tmp/`)는 뺐어요.
- `CLAUDE.md`는 `_CLAUDE.md`, `.claude`는 `_claude`로 이름을 바꿔 뒀어요. `restore.sh`가 되돌려요.
- 아티팩트 발행은 시험기에서 허락할 수 없어서 "바뀐 것 링크:" 줄은 "발행 못 함: …"이에요.
- 조사일은 시험을 돌린 컴퓨터의 날짜(11/29)로 찍힌 곳과 수업 날짜(11/30)로 적힌 곳이 섞여 있어요.
- research.csv의 값은 검색 요약이라 틀린 곳이 있을 수 있어요. 학생 화면에 그대로 싣지 않아요.

## 쓰는 법

```bash
classroom/tests/fixtures/day26_end/restore.sh fx_ops /경로/시험폴더/fx_ops
export TOK="$(cat classroom/tests/fixtures/day26_end/fx_ops/persona.json)"   # 칸을 비운 학생이면 TOK 없이
cd /경로/시험폴더/fx_ops && python3 <저장소>/classroom/tools/runchain.py <새 가이드.html> . ../결과.json p00 ...
```
