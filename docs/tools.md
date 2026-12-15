---
layout: default
title: CWL processes and execution
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# CWL processes and execution

## Process descriptions

CWL is the tool and workflow description standard. A Brick MAY contain one or more CWL process documents, including CommandLineTool, ExpressionTool, Workflow and Operation where defined by the declared CWL version. The native CWL input/output contracts, identifiers, labels, documentation, requirements, hints and references are authoritative. Support for a CWL version, class or requirement is a host capability.

The importer MUST NOT require a corresponding Agent Skill, cwl-tools metadata field, separate tool catalog, or a filename such as tools.cwl. Native semantic annotations and namespaced properties MAY supply additional metadata directly in CWL, following CWL/Schema Salad rules.

A CWL document may describe several processes (e.g. a packed graph). A host SHOULD retain their individual identities and references rather than merging their definitions destructively. Discovery of internal processes is distinct from exposure of public entry points.

## Executable implementation

CWL provides native execution descriptions for several process classes. CWL Operation describes an interface without prescribing a concrete executable implementation. The separate experimental [CWL Operation Bindings](https://github.com/open-cwl-extensions/cwl-operation-bindings) project binds Operations to executable code via namespaced CWL requirements. Its initial implementation targets ECMAScript modules running in browser module workers.

The binding specification, not this document, defines its execution contract. A conforming CWL process does not automatically imply a host can execute it; an unsupported required extension must not be silently ignored.

Further runtime support (Python, native commands, WebAssembly and others), dependency handling and execution environments remain open ([#2](https://github.com/researchbricks/brick-specification/issues/2), [#3](https://github.com/researchbricks/brick-specification/issues/3), [#4](https://github.com/researchbricks/brick-specification/issues/4)). Reuse existing bindings or runtime conventions wherever adequate. During R&D, prioritize practical experimentation; do not initiate community standardization outreach until there is experience and a reason to do so.

## Execution

Parsing, validation, index building and RDF extraction MUST NOT invoke a process. Actual execution is a separate, authorized host action with appropriate isolation. See [validation and trust](validation.md).
