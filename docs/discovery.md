---
layout: default
title: Discovery
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Discovery

## Recursive discovery

The importer MUST discover supported artifacts throughout the logical package tree, not only in the root. No location convention specific to Research Bricks is required. Discovery includes CWL files, potential Agent Skills and supported RDF-bearing documents. The importer SHOULD use format-aware parsing, not filename matching alone, to confirm candidate artifacts.

The following stages are conceptually distinct:

1. Enumerate files safely and discover candidate artifacts recursively.
2. Parse and validate candidates against the relevant standards.
3. Identify package resources and record source locations.
4. Extract structured metadata, normalize to RDF and apply relevance and vocabulary filtering.
5. Determine capabilities available in the host, including public process entry points.
6. Make authorized capabilities and relevant metadata available to consumers.

An implementation MAY combine or cache stages, provided the observable behavior is consistent. Discovery MUST NOT execute code or follow agent instructions.

## CWL

CWL files MAY have arbitrary names and reside in any directory. All recognizable CWL process documents in the package are candidates; multiple processes in a packed document and references to other CWL documents must be considered. Preserve identifiers, base paths and reference semantics. Do not concatenate files into a new CWL document merely to build a catalog.

Candidate discovery does not mean every process is a public tool. A package can contain internal subworkflows, dependencies or examples. How to select public entry points deterministically without mandatory new metadata or directory rules is an explicit open question ([issue #1](https://github.com/researchbricks/brick-specification/issues/1)). Until resolved, no normative rule exposes every discovered process automatically.

## Agent Skills

Discover directories containing the standard SKILL.md entry point recursively. Validate each candidate as an Agent Skill with its own directory as the skill root. Multiple discovered skill candidates are possible. Respect standard file and directory conventions; do not impose an extra Research Bricks location.

## Semantic metadata

Discover supported RDF-bearing sources recursively, including annotations within CWL and rendered Markdown. Source location alone does not establish semantic relevance. See [Linked Data](linked-data.md) for parsing and filtering.

## Diagnostics

An unsupported format, invalid candidate, inaccessible reference or ambiguous identity SHOULD be reported rather than silently treated as a valid capability. The exact candidate detection, diagnostics and error policy will be refined through fixtures ([issues #1](https://github.com/researchbricks/brick-specification/issues/1), [#11](https://github.com/researchbricks/brick-specification/issues/11), [#12](https://github.com/researchbricks/brick-specification/issues/12)).
