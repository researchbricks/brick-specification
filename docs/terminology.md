---
layout: default
title: Terminology and scope
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Terminology and scope

## Concepts

| Term | Meaning |
| --- | --- |
| Brick | A portable package of files interpreted as a unit. |
| Capability | A discoverable property of a Brick: CWL-described process, Agent Skill, or relevant structured information. |
| Artifact | A file or directory interpreted according to an underlying standard. |
| Process | A CWL-described computational process, including tools and workflows. |
| Candidate | A discovered artifact that may be valid, internal, illustrative, unsupported or publicly exposed. |
| Public entry point | A process exposed for use by a host; the exact selection rules are open. |
| Semantic resource | A package, file, process, skill, method, person, publication or other entity described with an RDF identifier or blank node. |
| Knowledge graph | The RDF projection of supported, relevant information extracted from packages. |
| Importer | An implementation that discovers, parses, validates and relates Brick resources. |
| Host | An application or execution environment that makes capabilities available. |
| Card | A platform-specific view of one or more resources, derived from metadata; not an authored package format. |

## Capability model

There is one Brick concept, not three mutually exclusive classes. A Brick MAY contain any combination of CWL processes, Agent Skills and relevant semantic information. A tool MAY have method documentation without a skill; a skill MAY contain no executable process; a knowledge-only Brick MAY describe a research method without any code.

A skill's prose may contain knowledge and instructions for an agent. Structured RDF annotations serve a different purpose: machine-readable information that hosts can interpret without asking an AI to read the prose. The capabilities overlap in content but not in representation or purpose.

## Boundaries

The specification defines interoperability, not the platform UI, agent orchestration, runtime scheduling, store catalog, user guide or visual design. The availability of a capability in a particular host does not determine whether its source artifact conforms to its own standard.
