#!/usr/bin/env bash
# Claude Code PostToolUse 훅 (Write|Edit|MultiEdit). 저장된 파일이 md/txt/docx/pptx면 noslop lint를 돌린다.
# exit 2 이면 stderr 내용이 Claude에게 차단 사유로 전달되고, Claude는 같은 턴에서 고쳐 다시 저장한다.
. "$(dirname "$0")/env.sh"
# 린터를 돌릴 수 없으면 저장을 막지 않는다. 세션 시작 훅이 이유를 알린다.
[ "$NOSLOP_READY" = 1 ] || exit 0
exec python3 -m noslop hook
