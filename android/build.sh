#!/usr/bin/env bash
# 回放电台 · 设备端构建（复用 Termux 原生 Bionic 工具链）
set -u
PROJ="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source /storage/emulated/0/WORK/02-工具链/dsh-build-env.sh
# 显式修正 tmpdir / 编码 / fork，避免 Gradle 找错临时目录
export JAVA_HOME="$S/lib/jvm/java-17-openjdk"
export PATH="$JAVA_HOME/bin:$S/bin:$B/bin:/system/bin"
export TMPDIR="$H/tmp"; mkdir -p "$TMPDIR"
export GRADLE_OPTS="-Djava.io.tmpdir=$TMPDIR -Dfile.encoding=UTF-8 -Dsun.jnu.encoding=UTF-8"
export JAVA_OPTS="-Djava.io.tmpdir=$TMPDIR -Dfile.encoding=UTF-8 -Dsun.jnu.encoding=UTF-8"
cd "$PROJ" || exit 1
LOG="$H/tmp/replayradio-build.log"
mkdir -p "$H/tmp"
TASK="${1:-:app:assembleRelease}"
"$GRADLE_BIN" "$TASK" --no-daemon 2>&1 | tee "$LOG"
RC=${PIPESTATUS[0]}
echo "BUILD EXIT=$RC (log: $LOG)"
exit $RC
