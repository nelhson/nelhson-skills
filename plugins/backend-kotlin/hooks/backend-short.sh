#!/usr/bin/env bash
# Router for the backend-kotlin skills, added to every message by the UserPromptSubmit hook in
# hooks.json (stdout becomes context). Prints only in a Kotlin server project, and only the
# lines for the framework(s) it finds in the Gradle build files:
#   Ktor server  -> "ktor-server" / io.ktor.server / io.ktor.plugin, or the ktorLibs.server.* / ktorLibs.plugins.ktor catalog
#   Spring Boot  -> "org.springframework.boot"
# A Ktor *client* alone (common in Android apps) does not match. Elsewhere it prints nothing.
dir="$(cd "$(dirname "$0")" && pwd)"
cd "${CLAUDE_PROJECT_DIR:-$PWD}" 2>/dev/null || exit 0   # Claude Code sets it for hooks
files="build.gradle.kts build.gradle gradle/libs.versions.toml $(ls ./*/build.gradle.kts ./*/build.gradle 2>/dev/null)"
ktor=0; spring=0
grep -qs -E 'ktor-server|io\.ktor\.plugin|io\.ktor\.server|ktorLibs\.(server|plugins\.ktor)' $files && ktor=1
grep -qs 'org\.springframework\.boot' $files && spring=1
[ $ktor -eq 0 ] && [ $spring -eq 0 ] && exit 0
lines="$(cat "$dir/backend-head.md")"
[ $ktor -eq 1 ] && lines="$lines $(cat "$dir/backend-ktor.md")"
[ $spring -eq 1 ] && lines="$lines $(cat "$dir/backend-spring.md")"
echo "$lines $(cat "$dir/backend-tail.md")"
exit 0
