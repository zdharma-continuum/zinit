#!/usr/bin/env bash
set -euo pipefail

installer="$(cd "$(dirname "$0")/.." && pwd)/scripts/install.sh"
fixture="$(mktemp -d)"
trap 'rm -rf -- "$fixture"' EXIT
export GIT_LOG="$fixture/git-log"
export ZINIT_HOME="$fixture/zinit"
export ZINIT_BRANCH=main ZINIT_COMMIT=
export ZINIT_REPO_DIR_NAME=zinit.git ZINIT_INSTALL_DIR="$ZINIT_HOME/zinit.git"
export NO_INPUT=1 NO_EDIT=1 NO_TUTORIAL=1
export TMPDIR="$fixture/tmp"
mkdir -p "$fixture/bin" "$ZINIT_INSTALL_DIR/.git" "$TMPDIR"

cat > "$fixture/bin/zsh" <<'SH'
#!/bin/sh
exit 0
SH
cat > "$fixture/bin/curl" <<'SH'
#!/bin/sh
[ "$2" = -o ] || exit 99
printf '#!/bin/sh\ncat\n' > "$3"
SH
cat > "$fixture/bin/git" <<'SH'
#!/bin/sh
[ "$1" = -C ] || exit 99
echo "$3" >> "$GIT_LOG"
case "$3" in
  fetch) exit "$FETCH_STATUS" ;;
  describe) echo v0.1.0 ;;
esac
SH
chmod +x "$fixture/bin/"*
export PATH="$fixture/bin:$PATH"

export FETCH_STATUS=31
status=0
bash "$installer" >"$fixture/output" 2>&1 || status=$?
if [[ $status != 31 ]]; then
  printf 'Expected fetch failure status 31, got %s\n' "$status" >&2
  cat "$fixture/output" >&2
  exit 1
fi
grep -Fq 'Failed to fetch Zinit branch main' "$fixture/output"
! grep -Eq '^(checkout|pull)$' "$GIT_LOG"

export FETCH_STATUS=0
: > "$GIT_LOG"
bash "$installer" >"$fixture/output" 2>&1
grep -Fxq checkout "$GIT_LOG"
grep -Fxq pull "$GIT_LOG"
