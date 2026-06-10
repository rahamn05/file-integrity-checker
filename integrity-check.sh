#!/bin/bash

HASH_DB=".hashes.db"

case "$1" in

init)
    target=$2
    find "$target" -type f -exec sha256sum {} \; > "$HASH_DB"
    echo "Hashes stored successfully."
    ;;

check)
    target=$2
    find "$target" -type f -exec sha256sum {} \; > current.db

    if diff "$HASH_DB" current.db >/dev/null; then
        echo "Status: Unmodified"
    else
        echo "Status: Modified (Hash mismatch)"
        diff "$HASH_DB" current.db
    fi

    rm -f current.db
    ;;

update)
    target=$2
    find "$target" -type f -exec sha256sum {} \; > "$HASH_DB"
    echo "Hash updated successfully."
    ;;

*)
    echo "Usage:"
    echo "./integrity-check.sh init <file/folder>"
    echo "./integrity-check.sh check <file/folder>"
    echo "./integrity-check.sh update <file/folder>"
    ;;
esac
