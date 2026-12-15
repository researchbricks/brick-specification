# Brick Specification

**Status: Experimental — Work in progress (R&D).**

This repository specifies how a Research Brick is packaged, discovered and interpreted using existing standards. It is an initial working draft, not a released standard. Breaking changes are expected. Every section, normative rule and example remains subject to review and implementation experiments.

- [Read the working specification](docs/index.md)
- [Open architecture questions and review tasks](https://github.com/researchbricks/brick-specification/issues)
- [Illustrative Brick packages](examples/)
- [GitHub Pages](https://researchbricks.github.io/brick-specification/) (available after deployment)

The specification is implementation-independent. The Research Bricks platform implements it; the platform's user experience, visual card design, Store and generated indexes are not part of the Brick format.

## Direction

A Brick is a directory or ZIP containing one or more discoverable capabilities: CWL-described processes, Agent Skills, and/or semantic information. No Research Bricks-specific manifest or directory layout is required. Existing standards remain authoritative for their own artifacts. The importer takes responsibility for discovering, extracting, validating and relating resources, not the author.

The experimental [CWL Operation Bindings](https://github.com/open-cwl-extensions/cwl-operation-bindings) project remains separate. The former Agent Skills CWL Extension is not a dependency of this specification.

## Review and publishing

Before a stable version, review the entire draft, validate it against real packages and develop conformance fixtures. See [the review issue](https://github.com/researchbricks/brick-specification/issues/12). The specification is authored in Markdown under `docs/`. GitHub Actions builds and publishes the documentation with GitHub Pages. A repository administrator must set **Settings → Pages → Source → GitHub Actions** if Pages is not yet configured; then run the workflow or push to `main`.

Licensing and formal governance are not decided here. This is not an official CWL or Agent Skills standard. No upstream standardization initiative is planned during the current experimentation phase.
