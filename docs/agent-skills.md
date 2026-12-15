---
layout: default
title: Agent Skills
---

[Specification index](index.md) · **Experimental working draft — not a stable standard**

# Agent Skills

## Reuse of the standard

An Agent Skill is a directory that conforms to the [Agent Skills specification](https://agentskills.io/specification). Its SKILL.md file and accompanying resources are interpreted according to that standard. Research Bricks MUST NOT require extensions to the Agent Skills frontmatter or require the skill to declare executable CWL tools.

A Brick MAY consist of an Agent Skill alone, or a skill combined with CWL descriptions and/or semantic metadata. An agent may read standard skill instructions that refer to useful files in the package, including CWL files, without an additional mandatory metadata field.

## Metadata

The importer SHOULD map supported native Agent Skills fields, including name and description, to RDF assertions about the skill resource. Additional semantic metadata may be supplied independently using supported formats. The natural-language content of a skill is not automatically a source of structured RDF assertions; only explicit supported annotations or documented native-field mappings are extracted.

## Independence

The former [Agent Skills CWL Extension](https://github.com/open-cwl-extensions/agent-skills-cwl-extension) is not required by the Brick Specification. CWL discovery and Agent Skills discovery are independent. Standard Agent Skills remain usable by other compliant agents.

Discovery of a skill MUST NOT activate it, execute its scripts or treat its prose as privileged host instructions. The host is responsible for trust boundaries and authorized use.
