# Lesson 04 - Continuous Delivery

## Objectives

- understand the role of immutable artifacts;
- separate building, delivering, and deploying;
- plan promotion and rollback.

## 1. One artifact

The **build once, deploy many** principle recommends building a version once
and promoting that exact artifact across environments. Rebuilding for each
environment can introduce untested differences.

An artifact can be:

- a container image;
- a library package;
- a compiled binary;
- a compressed archive containing scripts and configuration.

In the final project, the delivery job runs the approved utility to create
`production-data.tar.gz` and its checksum after all tests pass.

## 2. Versioning and traceability

Each artifact should be linked to the source code that produced it. Its
version, commit SHA, creation date, and test results help answer:

- which code is running in each environment;
- who approved the promotion;
- which checks were executed;
- which version can be restored.

## 3. Environments and promotion

A common flow is:

```text
Approved CI -> artifact -> staging -> approval -> production
```

Environment-specific configuration should not be embedded in the code. It is
provided at deployment time through variables, configuration files, or secret
management services.

## 4. Deployment strategies

- **rolling:** gradually replaces instances;
- **blue-green:** switches traffic between two complete environments;
- **canary:** sends a small portion of traffic to the new version;
- **feature flag:** enables new behavior without requiring another deployment.

Rollback should be planned before release. For databases, prefer
backward-compatible migrations so old and new versions can coexist during the
transition.

## Activity

For a project, define the artifact format and name, versioning policy,
environments, approvers, and rollback strategy.

## Review

1. Why should an artifact not be rebuilt for each environment?
2. What information links an artifact to its source code?
3. How does continuous delivery differ from deployment in this flow?