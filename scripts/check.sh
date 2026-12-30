#!/bin/bash
# 정령섬 한글 패치 상태를 보여 준다. 아무것도 고치지 않는다.
#   bash check.sh              스팀 라이브러리에서 게임을 찾는다
#   bash check.sh "게임 폴더"   게임 폴더를 직접 알려 준다
set -u
[ "$(uname -s)" = "Darwin" ] || { echo "맥이 아닙니다. 이 스킬은 맥 전용입니다."; exit 1; }
STEAM="$HOME/Library/Application Support/Steam"
game="${1:-}"
if [ -z "$game" ]; then
  while IFS= read -r lib; do
    if [ -d "$lib/steamapps/common/Spirit Island" ]; then game="$lib/steamapps/common/Spirit Island"; break; fi
  done < <(printf '%s\n' "$STEAM"; sed -n 's/^[[:space:]]*"path"[[:space:]]*"\(.*\)"[[:space:]]*$/\1/p' "$STEAM/steamapps/libraryfolders.vdf" 2>/dev/null)
fi
apps=("$game"/*.app)
if [ -z "$game" ] || [ ! -d "${apps[0]}" ]; then echo "게임: 못 찾음"; exit 1; fi
echo "게임 폴더: $game"

if pgrep -f "SpiritIsland.app/Contents/MacOS/" >/dev/null; then echo "게임 실행: 켜져 있음 (설치 전에 저장하고 꺼야 함)"; else echo "게임 실행: 꺼져 있음"; fi
if [ -f "$game/run_bepinex.sh" ] && [ -f "$game/BepInEx/core/BepInEx.Preloader.dll" ]; then echo "모드 로더: 있음"; else echo "모드 로더: 없음"; fi
if [ -f "$game/BepInEx/plugins/SpiritIslandKo/SpiritIslandKo.dll" ]; then echo "한글 패치: 있음"; else echo "한글 패치: 없음"; fi

# 스팀 계정이 여럿이면 하나라도 들어 있으면 된다. 스팀은 이 파일을 늦게 저장하기도 한다.
if grep -qs 'LaunchOptions.*Spirit Island/run_bepinex\.sh\\" %command%' "$STEAM"/userdata/*/config/localconfig.vdf; then
  echo "시작 옵션: 들어 있음"
else
  echo "시작 옵션: 안 보임 (방금 넣었다면 스팀이 아직 저장하지 않은 것일 수 있음)"
fi

log="$game/BepInEx/LogOutput.log"
if [ -f "$log" ]; then
  echo "마지막 실행 로그: $(stat -f '%Sm' -t '%Y-%m-%d %H:%M' "$log")"
  v="$(sed -n 's/.*Loading \[Spirit Island Korean \([0-9.]*\)\].*/\1/p' "$log" | tail -1)"
  if [ -n "$v" ]; then echo "로그 속 한글 패치: $v"; else echo "로그 속 한글 패치: 없음"; fi
  echo "오류 줄: $(grep -c '^\[Error' "$log")개"
else
  echo "마지막 실행 로그: 없음 (설치 뒤 아직 게임을 안 켰거나 모드 로더가 안 붙음)"
fi
