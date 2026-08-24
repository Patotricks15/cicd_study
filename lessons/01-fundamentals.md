# Lesson 01 - CI/CD Fundamentals

## Objectives

- understand the problem CI/CD solves;
- distinguish Continuous Integration, Delivery, and Deployment;
- recognize fast feedback as a central principle.

## 1. The problem

When changes remain isolated for too long, integrating them becomes expensive.
Conflicts grow, errors appear late, and releases depend on manual steps that
are difficult to reproduce. CI/CD reduces this risk through small changes,
automation, and frequent feedback.

## 2. Continuous Integration

**Continuous Integration (CI)** is the practice of frequently integrating
small changes into a shared repository. Each integration triggers automated
checks such as:

- syntax and style validation;
- unit and integration tests;
- static analysis and security checks;
- package or binary generation.

CI is not just a tool. The practice requires small commits, reliable tests,
and fast recovery when the main branch breaks.

## 3. Continuous Delivery

**Continuous Delivery** ensures that software approved by the pipeline is
ready to deploy. Releasing to production may still require human approval.

For example, each change to `main` is tested, packaged, and sent to an artifact
repository. An authorized person decides when to promote that version to
production.

## 4. Continuous Deployment

**Continuous Deployment** adds automatic production releases. Every change
that passes the defined controls is deployed without mandatory manual
approval.

| Practice | Automates tests | Produces a deliverable version | Automatically deploys to production |
| --- | --- | --- | --- |
| CI | Yes | Optional | No |
| Continuous Delivery | Yes | Yes | Not necessarily |
| Continuous Deployment | Yes | Yes | Yes |

## 5. Feedback loop

An effective pipeline responds early. Fast checks should run before expensive
ones, so the system does not spend minutes building code with invalid syntax.

```text
Commit -> validation -> tests -> package -> delivery -> deployment
            |           |
            +--- feedback to the team
```

## Activity

Choose a project you know and list:

1. three checks that could be automated;
2. the artifact that would be delivered;
3. one stage that would still require human approval.

## Review

1. Why do small commits support CI?
2. What is the difference between delivery and deployment?
3. Why should a failure stop the pipeline?