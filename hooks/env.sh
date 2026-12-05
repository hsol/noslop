# 훅 두 개가 같이 쓰는 환경 설정. source 로 읽는다.
# 플러그인으로 깔렸으면 CLAUDE_PLUGIN_ROOT 가 저장소 루트다. install.sh 로 깔았으면 ~/.noslop 을 쓴다.
# NOSLOP_READY=1 이면 python3 -m noslop 을 돌릴 수 있다는 뜻이다.
NOSLOP_HOME="${NOSLOP_HOME:-$HOME/.noslop}"
export NOSLOP_PROFILE="${NOSLOP_PROFILE:-$NOSLOP_HOME/profile.yaml}"
NOSLOP_READY=0
command -v python3 >/dev/null 2>&1 || return 0
if [ -n "$CLAUDE_PLUGIN_ROOT" ] && [ -d "$CLAUDE_PLUGIN_ROOT/noslop" ]; then
  # 의존성(pyyaml)은 플러그인 업데이트에도 남는 CLAUDE_PLUGIN_DATA 에 한 번만 깐다.
  DEPS="${CLAUDE_PLUGIN_DATA:-$NOSLOP_HOME/plugin-data}/py"
  export PYTHONPATH="$CLAUDE_PLUGIN_ROOT:$DEPS${PYTHONPATH:+:$PYTHONPATH}"
  if ! python3 -c "import yaml" >/dev/null 2>&1; then
    mkdir -p "$DEPS"
    python3 -m pip install --quiet --disable-pip-version-check --target "$DEPS" pyyaml >/dev/null 2>&1 \
      || python3 -m pip install --quiet --disable-pip-version-check --break-system-packages --target "$DEPS" pyyaml >/dev/null 2>&1
  fi
else
  export PYTHONPATH="$NOSLOP_HOME/noslop${PYTHONPATH:+:$PYTHONPATH}"
fi
python3 -c "import yaml, noslop" >/dev/null 2>&1 && NOSLOP_READY=1
