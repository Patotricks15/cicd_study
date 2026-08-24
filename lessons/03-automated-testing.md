# Lesson 03 - Automated Testing with Bash

## Objectives

- understand the role of tests in a pipeline;
- validate script output and exit status;
- run the test suite locally and in CI.

## 1. A command's contract

A command-line script has three observable outputs:

- `stdout`: normal output;
- `stderr`: diagnostics and error messages;
- exit status: `0` for success and nonzero for failure.

A good test verifies public behavior without depending on implementation
details.

## 2. Course application

The `scripts/backup.sh` file accepts a source directory and an archive path:

```bash
mkdir -p backups
bash scripts/backup.sh ./data ./backups/data.tar.gz
```

The command produces two files:

```text
backups/data.tar.gz
backups/data.tar.gz.sha256
```

The first contains compressed data. The second detects corruption or changes
to the package. The script also excludes `.git`, rejects an archive inside the
source directory, and creates a temporary package before publishing it.

## 3. Test suite

Run:

```bash
bash tests/test_backup.sh
```

The suite verifies:

1. archive and checksum creation;
2. integrity validation with `sha256sum`;
3. restoration and content comparison;
4. exclusion of `.git` metadata;
5. rejection of invalid source and archive paths;
6. support for absolute paths, relative paths, and spaces.

The test adds up failures and uses that number as its final exit status. Any
failure therefore causes the GitHub Actions job to fail automatically.

## 4. Characteristics of good tests

- they are independent and can run in any order;
- their names explain the expected behavior;
- they avoid uncontrolled network, time, or external state;
- they display expected and actual values when they fail;
- they cover success cases, boundaries, and relevant errors.

## Activity

Add an option that defines a retention period in days. Then write tests that
confirm old backups are identified without removing newer files. Run the suite
before pushing the commit.

## Review

1. Why does the test extract the package instead of only checking its existence?
2. What can a checksum detect?
3. How does GitHub Actions detect a test suite failure?