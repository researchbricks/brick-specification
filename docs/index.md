---
layout: default
title: Brick Specification
---

# Brick Specification

**Status: Experimental — Work in progress (R&D).**  
Initial working draft, 2026-12-15. No stable release or conformance claim is implied. Breaking changes are expected. All requirements, terminology and examples must be revisited against practical experiments.

## Abstract

A Brick is a portable collection of files that can provide executable research processes, instructions for AI agents, and/or structured information about research methods, software and other relevant resources. It is not a new programming, workflow, skill or RDF serialization format. This specification describes interoperable packaging, discovery and interpretation of existing formats, with minimal authoring overhead.

## Contents

1. [Terminology and scope](terminology.md)
2. [Packaging](packaging.md)
3. [Discovery](discovery.md)
4. [CWL processes and execution](tools.md)
5. [Agent Skills](agent-skills.md)
6. [Linked Data extraction and relevance](linked-data.md)
7. [Metadata vocabulary and card projection](vocabulary.md)
8. [Validation and trust](validation.md)
9. [Conformance and open questions](conformance.md)

## Design principles

- **Standards first.** Reuse existing specifications and extensions where available.
- **Minimal authoring overhead.** A maker should not have to repeat declarations or maintain a Brick-specific manifest.
- **Structure independence.** Discover artifacts recursively; respect only constraints required by the underlying standards.
- **Independent capabilities.** Do not require an executable process to be wrapped in an Agent Skill, or knowledge to be executable.
- **Progressive enrichment.** Allow minimal packages and richer methodology over time.
- **Platform independence.** Underlying artifacts remain usable in their own ecosystems.
- **Semantic interoperability.** Normalize supported metadata into an RDF graph.
- **Discovery over declaration.** Infer capabilities from actual files; distinguish discovery from publication and execution.
- **Extend only when necessary.** Establish gaps through experiments before extending standards.

## Normative status

The words MUST, MUST NOT, SHOULD, SHOULD NOT and MAY have the meanings described in [BCP 14](https://www.rfc-editor.org/info/bcp14) when capitalized. In this draft they describe the current intended design, not an already tested conformance standard. Explicitly open questions are not requirements.

## References

- [Common Workflow Language v1.2](https://www.commonwl.org/v1.2/)
- [Agent Skills specification](https://agentskills.io/specification)
- [RDF 1.1 Concepts](https://www.w3.org/TR/rdf11-concepts/)
- [RO-Crate](https://www.researchobject.org/ro-crate/)
- [Experimental CWL Operation Bindings](https://github.com/open-cwl-extensions/cwl-operation-bindings)
- [Repository and open issues](https://github.com/researchbricks/brick-specification)
