# Lesson 06 - Operations and Best Practices

## Objectives

- diagnose pipeline failures;
- protect credentials and dependencies;
- plan improvements to the final project.

## 1. Diagnostics

When investigating a failure:

1. find the first step that failed;
2. read the command message and exit status;
3. reproduce the same command locally;
4. compare tool versions and environment variables;
5. fix the cause and keep a test that prevents regression.

Do not repeatedly restart a flaky test. Identify the dependency on time,
network, execution order, or shared state that makes the result unpredictable.

## 2. Security

- never commit tokens, passwords, or keys;
- store credentials in GitHub Actions Secrets;
- grant minimum permissions to `GITHUB_TOKEN`;
- review third-party actions and pin trusted versions;
- avoid printing secrets in logs;
- keep runners and dependencies up to date.

GitHub environments can require reviewers and restrict which branches access
their secrets. This creates an explicit control before production.

## 3. Performance and maintenance

- cache only reproducible dependencies;
- parallelize independent jobs;
- cancel outdated runs from the same branch when appropriate;
- set timeouts to prevent stuck jobs;
- keep CI commands executable in the local environment;
- track duration, failure rate, and mean time to recovery.

## 4. Main branch protection

Configure a rule that requires a pull request, review, and a successful test
job before merging. The pipeline then actively protects the integration flow
instead of only reporting its status.

## Final challenge

Evolve the project with these changes:

1. accept and test a configurable list of exclusion patterns;
2. add ShellCheck to the pipeline;
3. define and test a backup retention policy;
4. configure protection for the `main` branch;
5. encrypt the artifact before storing it outside GitHub.

## Review

1. What is the first step when diagnosing a failure?
2. Where should credentials be stored?
3. Why should a CI command also work locally?