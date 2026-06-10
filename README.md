# File Integrity Checker

## Description
A Bash script that verifies the integrity of files and directories using SHA-256 hashing. It helps detect unauthorized changes by comparing current file hashes with previously stored hashes.

## How I Created This Project

1. Created a Bash script called `integrity-check.sh`.
2. Used the `sha256sum` command to generate hashes for files.
3. Stored the generated hashes in a local database file.
4. Added an `init` option to save the initial hashes.
5. Added a `check` option to compare current hashes with stored hashes.
6. Added an `update` option to refresh hashes after legitimate changes.
7. Tested the script by modifying files and verifying that changes were detected.

## Features

- SHA-256 hashing
- File integrity verification
- Tampering detection
- Hash database update
- Supports files and directories

## Usage

Initialize hashes:

```bash
./integrity-check.sh init <path>
