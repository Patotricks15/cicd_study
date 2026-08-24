# Lesson 05 - Pipeline with GitHub Actions

## Objectives

- read the structure of a workflow;
- understand events, permissions, and job dependencies;
- connect the workflow to the Bash tests.

## 1. Location and structure

GitHub looks for workflows in `.github/workflows/`. The project uses this
structure:

```yaml
name: CI and delivery

on:
  push:
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: bash tests/test_backup.sh
```

- `name` identifies the workflow in the interface;
- `on` defines the events that start it;
- `jobs` groups units of work;
- `runs-on` selects the runner image;
- `uses` reuses an action;
- `run` executes a shell command.

## 2. Final pipeline

The `test` job checks out the repository, validates Bash syntax with `bash -n`,
and runs functional scenarios. They create temporary data, generate a backup,
validate its checksum, restore the package, and compare its contents. A
nonzero exit status fails the job.

The `delivery` job declares `needs: test`, so it starts only after the tests
pass. Its condition limits delivery to `push` events on `main`; pull requests
validate the code but do not produce an official delivery.

## 3. Permissions

The workflow defines:

```yaml
permissions:
  contents: read
```

This follows the principle of least privilege: the automatic token can only
read repository contents. Uploading artifacts from the current run does not
require repository write access.

## 4. Publish on GitHub

Initialize and push the repository if needed:

```bash
git init
git add .
git commit -m "add CI/CD course and pipeline"
git branch -M main
git remote add origin REPOSITORY_URL
git push -u origin main
```

Then open the **Actions** tab on GitHub. A green run means every command
completed successfully. On a `main` run, the `production-backup` artifact is
available on the run page with its SHA-256 checksum.

## Activity

Change an assertion to an incorrect value, push the change to a branch, and
inspect the failure log. Fix the test and compare the two runs.

## Review

1. What does `needs` do?
2. Why is delivery limited to `main`?
3. What happens when a test returns status `1`?