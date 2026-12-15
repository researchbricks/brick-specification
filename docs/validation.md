---
layout: default
title: Validation and trust
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Validation and trust

## Independent validation layers

| Layer | Question |
| --- | --- |
| Packaging | Can the source be safely opened and enumerated? |
| Artifact syntax | Can the relevant CWL, Agent Skill or RDF document be parsed? |
| Standard conformance | Does it satisfy the underlying standard and declared version? |
| Capability discovery | Which relevant processes, skills or semantic resources are present? |
| Execution support | Does the host support the required runtime, dependencies and capabilities? |
| Semantic completeness | Is there enough supported and relevant metadata for the intended use? |
| Methodology and evidence | Are methodological claims, limitations and evidence described and independently assessed? |

A host MUST distinguish invalid, unsupported, unavailable and incomplete capabilities. Missing rich method metadata does not by itself invalidate an otherwise valid CWL process or skill. A valid artifact does not imply scientific validation, safe execution or a trustworthy author.

## Trust boundaries

Importing a Brick is not authorization to execute it. The importer MUST treat all package content as untrusted input. In particular:

- Reject unsafe extraction paths and prevent traversal outside the package.
- Apply resource limits to archive expansion and parsers; do not follow unsafe symlinks.
- Do not execute code, scripts, CWL expressions or skill instructions as a consequence of discovery.
- Control remote resolution (including JSON-LD contexts and XML external entities); never assume a reference grants network or filesystem access.
- Preserve origin and diagnostics; do not silently elevate author-supplied claims to verified evidence.

Runtime execution requires explicit host authorization and isolation appropriate to the environment. Network access, filesystem access, agent permissions, package integrity, dependency installation and resource limits need a threat model and further experiments ([#5](https://github.com/researchbricks/brick-specification/issues/5)). These initial safeguards are not a complete security specification.

## Validation tooling

Use upstream validators and parsers where possible, supplemented by tests of discovery, metadata mappings and graph filtering. The repository does not yet include a reference validator or executable conformance test suite.
