---
layout: default
title: Linked Data extraction and relevance
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Linked Data extraction and relevance

## Purpose

Semantic metadata describes packages and resources such as tools, skills, methods, algorithms, authors, publications, evidence and limitations. A knowledge-only Brick may contain just relevant structured information. The author may choose a supported RDF representation and place it anywhere in the package; no Research Bricks-specific metadata manifest or canonical authored serialization is required.

## Extraction model

The intended importer supports standards-based extraction of RDF from multiple sources. The following is the target scope, not a claim that every parser is implemented today.

| Source | Extraction |
| --- | --- |
| CWL | Native fields via documented mappings; semantically annotated/namespaced properties via CWL/Schema Salad semantics |
| Agent Skills | Documented mappings of supported SKILL.md frontmatter |
| Turtle, JSON-LD, RDF/XML, N-Triples, TriG, N-Quads and other standard RDF serializations | Appropriate standards-compliant RDF parser |
| HTML | RDFa and embedded JSON-LD |
| Markdown | Convert to HTML using a defined rendering profile, then extract supported semantic annotations as for HTML |
| RO-Crate | JSON-LD and RO-Crate profile semantics |

RDF format support MUST be explicit and versioned; “any format” is a design goal, not permission to guess at arbitrary file syntax. Unannotated prose is not RDF. Markdown fenced and inline code examples MUST remain inert; do not parse escaped example markup as active annotations. Rendering is an extraction step, not execution of scripts. The format matrix, content detection, Markdown profile, parser versions and errors are open ([#11](https://github.com/researchbricks/brick-specification/issues/11)).

RO-Crate is a reusable optional standard for rich package metadata, not a required manifest. When authors choose RO-Crate, its own metadata document and conventions apply. Other RDF documents may describe the same resources without RO-Crate packaging.

## Identity and normalization

Normalize successfully extracted assertions into a common RDF representation. Resolve relative identifiers against the appropriate document/base IRI and retain mappings to package resources. Preserve distinctions between a package, source document, process, skill, method and implementation. Blank nodes and external resources must be handled without conflating unrelated entities. A source may contribute assertions about another file.

The exact stable package identity and cross-file reference scheme remain open ([#6](https://github.com/researchbricks/brick-specification/issues/6)). Record source provenance at assertion level where practicable. Do not interpret RDF merely because it appears in the package.

## Filtering

The importer MUST apply both filters to the internal graph projection:

1. **Vocabulary filter:** retain properties and type assertions supported by a documented semantic profile. Unsupported terms are omitted from the projected graph, not deleted from files. External IRIs may still be meaningful values of supported relations.
2. **Relevance filter:** retain assertions concerning the Brick and its relevant resources, including relationships to methods, people, publications and evidence, as determined by identity and supported relations. Exclude disconnected or irrelevant graphs and example data. A recognized vocabulary alone is insufficient.

The exact anchoring, graph traversal, blank-node closure, order of filtering and treatment of examples are unresolved ([#7](https://github.com/researchbricks/brick-specification/issues/7)). A metadata-only package needs an identifiable semantic anchor; the rules must not assume a skill or CWL file exists. Filtering is not proof that a claim is correct.

## Merge and provenance

Assertions may be duplicated or contradictory across sources. The projection SHOULD preserve provenance and surface meaningful conflicts, without arbitrary last-file-wins semantics. Precedence, multivalued properties, source identity and conflict reporting remain open ([#8](https://github.com/researchbricks/brick-specification/issues/8)).

Never discard original information simply because the current host does not support a term. The original package is authoritative as source material and can be reprocessed when the supported profile changes.

## Safe processing

Metadata extraction MUST NOT execute code, run agent instructions, load arbitrary remote documents or expand unbounded content. JSON-LD contexts, XML entities, imports and reference resolution require a defined safe policy. See [validation](validation.md).
