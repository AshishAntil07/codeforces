
#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ARCHIVE="$ROOT/archive"

usage() {
    echo "Usage: ./save.sh <problem_id> <rust|cpp|js> [...] [--force]"
    echo "Example: ./save.sh 2276A rust cpp --force"
    exit 1
}

[[ $# -ge 2 ]] || usage

ID="$1"
shift

FORCE=false

# Extract optional trailing --force
if [[ "${@: -1}" == "--force" ]]; then
    FORCE=true
    set -- "${@:1:$(($# - 1))}"
fi

[[ $# -ge 1 ]] || usage

# Validate problem ID
if [[ ! "$ID" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    echo "Error: Invalid problem ID: $ID"
    exit 1
fi

DEST="$ARCHIVE/$ID"

declare -a FILES=()
declare -a LANGUAGES=()

# Resolve language arguments
for lang in "$@"; do
    case "$lang" in
        rust) file="code.rs" ;;
        cpp)  file="code.cpp" ;;
        js)   file="code.js" ;;
        *)
            echo "Error: Unknown language '$lang'"
            usage
            ;;
    esac

    for existing in "${LANGUAGES[@]}"; do
        if [[ "$existing" == "$lang" ]]; then
            echo "Error: Duplicate language '$lang'"
            exit 1
        fi
    done

    LANGUAGES+=("$lang")
    FILES+=("$file")
done

# Validate source files
for file in "${FILES[@]}"; do
    if [[ ! -f "$ROOT/$file" ]]; then
        echo "Error: Source file '$file' does not exist"
        exit 1
    fi
done

# Handle existing archive
if [[ -e "$DEST" ]]; then
    if [[ "$FORCE" != true ]]; then
        echo "Error: Archive '$ID' already exists!"
        echo "Use --force to overwrite selected files."
        exit 1
    fi

    if [[ ! -d "$DEST" ]]; then
        echo "Error: '$DEST' exists but is not a directory."
        exit 1
    fi
else
    mkdir -p "$DEST"
fi

# Copy selected files
for file in "${FILES[@]}"; do
    cp -p -- "$ROOT/$file" "$DEST/$file"
    echo "  + $file"
done

echo
echo "Archived problem $ID successfully!"
echo "Location: $DEST"
