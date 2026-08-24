# Lesson 02 - Anatomy of a CI Pipeline

## Objectives

- identify triggers, jobs, steps, and runners;
- order checks by cost and feedback value;
- define objective success criteria.

## 1. Components

A pipeline usually contains:

- **trigger:** an event that starts a run, such as `push` or `pull_request`;
- **runner:** the machine that executes the work;
- **job:** a unit of execution with its own environment;
- **step:** a command or action inside a job;
- **artifact:** a file produced and retained by a run;
- **secret:** sensitive data securely provided to the pipeline.

## 2. Recommended flow

Start with inexpensive, deterministic checks:

1. retrieve the source code;
2. prepare the environment;
3. validate formatting and syntax;
4. run unit tests;
5. run integration tests;
6. build the artifact;
7. publish or deploy according to policy.

Independent jobs can run in parallel. When a dependency exists, the pipeline
should declare it explicitly.

## 3. Quality criteria

A useful pipeline should be:

- **repeatable:** the same input produces the same result;
- **fast:** it delivers feedback while the change is still in context;
- **reliable:** failures indicate real defects, not random instability;
- **observable:** logs identify the failed stage and its cause;
- **secure:** it uses only the required permissions and credentials.

## 4. Fail early

In Bash, `set -euo pipefail` helps stop a script when a command fails, an
undefined variable is used, or a command in a pipeline fails. Each command
should still provide understandable error messages.

## Activity

Design a pipeline for a web application containing linting, unit tests, a
build, integration tests, and delivery. Identify which jobs can run in
parallel and which depend on another result.

## Review

1. What is the difference between a job and a step?
2. Why validate syntax before running expensive tests?
3. When should an artifact be retained?