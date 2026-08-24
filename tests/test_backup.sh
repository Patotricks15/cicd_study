#!/usr/bin/env bash

set -uo pipefail

readonly ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
readonly SCRIPT="$ROOT_DIR/scripts/backup.sh"

total=0
failures=0
test_area="$(mktemp -d)"
trap 'rm -rf "$test_area"' EXIT

record_result() {
    local status="$1"
    local description="$2"
    total=$((total + 1))

    if [[ "$status" -eq 0 ]]; then
        printf 'PASS: %s\n' "$description"
    else
        printf 'FAIL: %s\n' "$description"
        failures=$((failures + 1))
    fi
}

source_directory="$test_area/project data"
archive="$test_area/artifacts/project.tar.gz"
restore_directory="$test_area/restore"
mkdir -p "$source_directory/subdirectory" "$source_directory/.git" "$(dirname "$archive")" "$restore_directory"
printf 'environment=production\n' > "$source_directory/config.env"
printf 'important content\n' > "$source_directory/subdirectory/file with spaces.txt"
printf 'must not be archived\n' > "$source_directory/.git/config"

if bash "$SCRIPT" "$source_directory" "$archive" >/dev/null; then
    backup_status=0
else
    backup_status=$?
fi
record_result "$backup_status" 'creates a backup successfully'

[[ -f "$archive" && -f "$archive.sha256" ]]
record_result "$?" 'creates the archive and its checksum'

(
    cd "$(dirname "$archive")" || exit 1
    sha256sum --check "$(basename "$archive.sha256")" >/dev/null
)
record_result "$?" 'validates archive integrity with SHA-256'

tar -xzf "$archive" -C "$restore_directory"
cmp -s \
    "$source_directory/subdirectory/file with spaces.txt" \
    "$restore_directory/$(basename "$source_directory")/subdirectory/file with spaces.txt"
record_result "$?" 'restores files without changing their contents'

if tar -tzf "$archive" | grep -Eq '(^|/)\.git(/|$)'; then
    git_status=1
else
    git_status=0
fi
record_result "$git_status" 'excludes Git metadata'

if bash "$SCRIPT" "$test_area/missing" "$test_area/failure.tar.gz" >/dev/null 2>&1; then
    invalid_source_status=1
else
    invalid_source_status=0
fi
record_result "$invalid_source_status" 'rejects a missing source directory'

if bash "$SCRIPT" "$source_directory" "$source_directory/backup.tar.gz" >/dev/null 2>&1; then
    invalid_archive_status=1
else
    invalid_archive_status=0
fi
record_result "$invalid_archive_status" 'rejects an archive path inside the source directory'

mkdir -p "$test_area/relative-run/source" "$test_area/relative-run/output"
printf 'data\n' > "$test_area/relative-run/source/data.txt"
(
    cd "$test_area/relative-run" || exit 1
    bash "$SCRIPT" source output/backup.tar.gz >/dev/null || exit 1
    cd output || exit 1
    sha256sum --check backup.tar.gz.sha256 >/dev/null
)
record_result "$?" 'supports relative paths and creates a valid checksum'

help_output="$(bash "$SCRIPT" --help)"
[[ "$help_output" == *'SOURCE_DIRECTORY ARCHIVE.tar.gz'* ]]
record_result "$?" 'documents arguments in the --help output'

printf '\nTests: %d | Failures: %d\n' "$total" "$failures"
exit "$failures"