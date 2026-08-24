#!/usr/bin/env bash

set -euo pipefail

show_usage() {
    printf 'Usage: %s SOURCE_DIRECTORY ARCHIVE.tar.gz\n' "${0##*/}"
}

fail() {
    printf 'Error: %s\n' "$1" >&2
    exit 1
}

if [[ "${1:-}" == '--help' ]]; then
    show_usage
    exit 0
fi

[[ $# -eq 2 ]] || {
    show_usage >&2
    exit 2
}

source_directory="${1%/}"
archive="$2"

[[ -d "$source_directory" ]] || fail "source directory does not exist: $source_directory"
[[ "$archive" == *.tar.gz ]] || fail 'archive name must end in .tar.gz'

archive_directory="$(dirname "$archive")"
[[ -d "$archive_directory" ]] || \
    fail "archive directory does not exist: $archive_directory"

absolute_source="$(cd "$source_directory" && pwd -P)"
absolute_archive="$(cd "$archive_directory" && pwd -P)/$(basename "$archive")"
archive="$absolute_archive"
archive_directory="$(dirname "$archive")"

if [[ "$absolute_archive" == "$absolute_source"/* ]]; then
    fail 'the backup archive cannot be stored inside the source directory'
fi

temporary_archive="$(mktemp "$archive_directory/.backup.XXXXXX.tar.gz")"
temporary_checksum="$(mktemp "$archive_directory/.backup.XXXXXX.sha256")"

clean_up() {
    rm -f "$temporary_archive" "$temporary_checksum"
}
trap clean_up EXIT

tar \
    --exclude="$(basename "$absolute_source")/.git" \
    -czf "$temporary_archive" \
    -C "$(dirname "$absolute_source")" \
    "$(basename "$absolute_source")"

mv "$temporary_archive" "$archive"
(
    cd "$archive_directory"
    sha256sum "$(basename "$archive")" > "$temporary_checksum"
)
mv "$temporary_checksum" "$archive.sha256"

trap - EXIT
printf 'Backup created: %s\nChecksum: %s\n' "$archive" "$archive.sha256"