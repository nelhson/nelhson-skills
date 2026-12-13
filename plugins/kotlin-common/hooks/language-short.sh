#!/usr/bin/env bash
# Router for the kotlin-common skills, added to every message by the UserPromptSubmit hook in
# hooks.json (stdout becomes context). Prints only in a Gradle project that uses Kotlin (Android,
# backend or plain JVM): "kotlin" appears in a root or module build file, the version catalog or
# gradle.properties. Elsewhere it prints nothing.
dir="$(cd "$(dirname "$0")" && pwd)"
cd "${CLAUDE_PROJECT_DIR:-$PWD}" 2>/dev/null || exit 0   # Claude Code sets it for hooks
files="build.gradle.kts build.gradle gradle/libs.versions.toml gradle.properties $(ls ./*/build.gradle.kts ./*/build.gradle 2>/dev/null)"
if { [ -f settings.gradle.kts ] || [ -f settings.gradle ]; } && grep -qs -i 'kotlin' $files; then
  cat "$dir/language-short.md"
fi
exit 0
