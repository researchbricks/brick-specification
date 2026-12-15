---
layout: default
title: Conformance and open questions
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Conformance and open questions

## Status

This is an experimental draft. No stable conformance level or certification exists. The project MUST review this document, validate illustrative examples with appropriate upstream tools, implement realistic prototypes and agree on deterministic behavior before a release. Requirements in this draft are provisional.

A future conformance model should distinguish package validity, importer behavior, supported input formats and runtime capability. It should not equate interoperability with the current Research Bricks platform implementation.

## Open work

| Issue | Topic |
| --- | --- |
| [#1](https://github.com/researchbricks/brick-specification/issues/1) | Public entry points vs internal CWL processes and examples |
| [#2](https://github.com/researchbricks/brick-specification/issues/2) | Additional runtimes and existing bindings |
| [#3](https://github.com/researchbricks/brick-specification/issues/3) | Dependency management and reproducible execution |
| [#4](https://github.com/researchbricks/brick-specification/issues/4) | Execution environments and host capability model |
| [#5](https://github.com/researchbricks/brick-specification/issues/5) | Execution security and trust |
| [#6](https://github.com/researchbricks/brick-specification/issues/6) | Semantic resource identity |
| [#7](https://github.com/researchbricks/brick-specification/issues/7) | Relevance and vocabulary filtering |
| [#8](https://github.com/researchbricks/brick-specification/issues/8) | Conflicts and duplicates |
| [#9](https://github.com/researchbricks/brick-specification/issues/9) | Research vocabularies and semantic profiles |
| [#10](https://github.com/researchbricks/brick-specification/issues/10) | Minimum metadata and card granularity |
| [#11](https://github.com/researchbricks/brick-specification/issues/11) | RDF extraction formats and parser behavior |
| [#12](https://github.com/researchbricks/brick-specification/issues/12) | Full review and conformance fixtures |
| [#13](https://github.com/researchbricks/brick-specification/issues/13) | Landscape of tool/workflow description formats and interoperability adapters |
| [#14](https://github.com/researchbricks/brick-specification/issues/14) | Landscape of scientific metadata, methodology, evidence and crosswalks |

Issues #13 and #14 contain initial source-based landscape surveys. Evaluate real artifacts, existing mappings and adapters before adopting additional formats or defining new terms. These surveys are non-normative; CWL and the current RDF approach remain the working baseline.

## Illustrative fixtures

See [example packages](https://github.com/researchbricks/brick-specification/tree/main/examples). They demonstrate the direction but are not yet normative or verified by a reference importer. Future conformance tests should include nested tools, independent skills, RDF-only knowledge, combined packages, internal CWL processes, duplicate identities, cross-file metadata, example graphs, malformed archives and unsupported runtimes.

The Store, generated graph/index caches and user-facing guides are later platform work. Community standardization outreach is deferred until the R&D results justify it.
