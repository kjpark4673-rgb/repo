#!/usr/bin/env bash
# git commit 메시지에 모델 이름이 들어가면 막는다 (공개 저장소 규칙, CLAUDE.md 참고).
input=$(cat)
cmd=$(printf '%s' "$input" | python3 -c 'import sys,json; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)
case "$cmd" in *"git commit"*) ;; *) exit 0 ;; esac
if printf '%s' "$cmd" | grep -qiE 'claude[ -](opus|sonnet|haiku|fable)|claude-(opus|sonnet|haiku|fable)-[0-9]'; then
  echo "커밋 메시지에 모델 이름이 있어요. 끝줄은 'Co-Authored-By: Claude <noreply@anthropic.com>'으로 쓰세요." >&2
  exit 2
fi
exit 0
