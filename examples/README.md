# Illustrative Bricks

**Work in progress.** These examples illustrate independent capabilities and free directory placement. They have not been tested with a Brick importer and do not establish unresolved identity, public entry point or vocabulary rules.

- `nested-tool/`: CWL and code in a nested directory; uses the experimental Operation binding.
- `interview-coach/`: standalone Agent Skill; no CWL.
- `card-sorting/`: knowledge-only Turtle with an illustrative package-relative subject.
- `combined/`: a skill, CWL and cross-file RDF; no manifest.

The CWL Operation binding uses the namespace declared by its separate experimental specification. Runtime support and namespace resolution depend on the host. The Agent Skills samples must be checked with the upstream validator before claiming conformance. The RDF identity convention in the examples is provisional (issue #6).
