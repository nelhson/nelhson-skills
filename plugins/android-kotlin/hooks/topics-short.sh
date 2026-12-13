#!/usr/bin/env bash
# Router for the android-kotlin topic skills, added to every message by the UserPromptSubmit
# hook in hooks.json (stdout becomes context). Prints only in an Android project: a Gradle
# build plus a module manifest (*/src/main/AndroidManifest.xml). Elsewhere it prints nothing.
dir="$(cd "$(dirname "$0")" && pwd)"
cd "${CLAUDE_PROJECT_DIR:-$PWD}" 2>/dev/null || exit 0   # Claude Code sets it for hooks
if { [ -f settings.gradle.kts ] || [ -f settings.gradle ]; } \
   && ls ./*/src/main/AndroidManifest.xml >/dev/null 2>&1; then
  cat "$dir/topics-short.md"
fi
exit 0
