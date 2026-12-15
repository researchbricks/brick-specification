---
layout: default
title: Metadata vocabulary and card projection
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Metadata vocabulary and card projection

## Supported semantic profile

Reuse existing terms before creating new ones. Candidate vocabularies include [Schema.org](https://schema.org/), [Dublin Core Terms](https://www.dublincore.org/specifications/dublin-core/dcmi-terms/), [RO-Crate](https://www.researchobject.org/ro-crate/), [PROV-O](https://www.w3.org/TR/prov-o/) and CWL/Schema Salad terms. This list is exploratory; it is not an approved namespace allowlist. The supported profile SHOULD define specific terms and mappings, not blindly accept all statements from entire namespaces.

Common metadata needs include name/title, description, creator, contributors, version, license, keywords, relations to other resources and references. CWL label/doc and Agent Skills name/description can contribute through explicit native-field mappings; duplicate authoring is not required.

## Research methodology

The semantic profile should support:

- Research method and its purpose, research questions and applicable stages.
- Appropriate and inappropriate use cases, assumptions, prerequisites and limitations.
- Relevant inputs, outputs, populations, sampling considerations and methodological guidance where meaningful.
- Scientific publications, sources and evidence.
- Alternatives and relationships between methods, tools, algorithms and skills.
- Implementation-specific validation, benchmark results, known failure modes and uncertainty.

Distinguish a method's scientific basis from evidence that a specific implementation is valid, reliable or effective. The presence of a citation is not proof of quality. A method can have many implementations and a tool may support multiple methods. Avoid inventing one universal sample-size rule or forcing every method into the same set of fields.

Vocabulary selection, term semantics, versioning and possible [SHACL](https://www.w3.org/TR/shacl/) constraints are open ([#9](https://github.com/researchbricks/brick-specification/issues/9)). New terms should address demonstrated gaps.

## Card projection

Cards are derived views of the graph, not a new artifact type or separately authored file. The platform may show capabilities, names, descriptions, methods, inputs/outputs, provenance, references and quality indicators. It may show a package-level card or resource-level cards according to its UI model.

A rich methodology is desirable but should not prevent importing a valid minimal tool or skill. The minimum metadata profile, fallback behavior, card granularity and completeness indicators remain open ([#10](https://github.com/researchbricks/brick-specification/issues/10)). The specific card layout and visual design are outside this specification.
