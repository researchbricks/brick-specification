---
layout: default
title: Packaging
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Packaging

## Container

A Brick is supplied as a directory or ZIP archive representing a logical package root. The importer MUST NOT require a Research Bricks-specific manifest, metadata filename, top-level layout or CWL filename. Underlying standards MAY impose their own structure (for example an Agent Skill's SKILL.md and directory naming requirements, or RO-Crate's metadata filename when used).

The package MUST contain at least one recognizable and valid capability to be considered a useful Brick; the precise conformance threshold for incomplete or metadata-only packages is under review. An arbitrary collection of files is not automatically meaningful.

Files MAY be nested freely. A package MAY contain documentation, code, assets, examples, dependencies and other supporting files. Relative references MUST be interpreted in the context required by the originating format. Archive extraction and reference resolution MUST NOT permit uncontrolled access outside the package.

No additional JSON manifest is required, including for metadata. If present, a valid RO-Crate metadata document MAY describe the package and its resources using existing conventions. A minimal CWL tool or Agent Skill does not require RO-Crate.

## Identity and preservation

The importer MUST retain access to original artifacts and MUST NOT rewrite or discard source files merely because their metadata is not used by Research Bricks. A package-relative identity mechanism is needed for linking across files; its precise URI scheme, handling of wrapper directories, versioning and relocation remain open ([issue #6](https://github.com/researchbricks/brick-specification/issues/6)).

## Distribution and indexing

The original directory or ZIP is the source artifact. A future Store MAY generate a pre-parsed capability index and normalized RDF cache, identified by source content and parser version. Such generated data is not a required authored file and is out of scope for the initial format. It must not be required for independent use of a Brick.
