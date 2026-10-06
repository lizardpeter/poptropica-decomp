# Evidence model

Every derived statement should be able to answer: **what bytes prove this?**

## Artifact

Stable identity for an input file.

Required fields:

- normalized source path;
- SHA-256;
- byte length;
- detected kind;
- provenance/source collection when known.

Paths are descriptive. The hash is the stable identity.

## Observation

A fact directly parsed from bytes, such as:

- SWF version is 10;
- tag 82 starts at logical offset 0x1234;
- an ABC multiname references a specific namespace/name pair;
- a method body contains a callproperty at bytecode offset N.

Observations should not contain speculative semantic names.

## Interpretation

A human/agent conclusion supported by one or more observations, for example:

- class X is the island quest controller;
- save field Y means "carrot island completed";
- request path Z updates costume state.

Interpretations need:

- confidence;
- evidence links;
- optional competing hypotheses;
- history when a prior interpretation is superseded.

## Equivalence

Cross-version equivalence is semantic, not binary identity.

Examples:

- an AS2 timeline symbol and AS3 class represent the same NPC;
- two island builds implement the same quest flag differently;
- an HTML5 Haxe class replaces a Flash subsystem.

Each equivalence edge should state the dimension: `same_character`, `same_scene`, `same_quest_state`, `implements`, `supersedes`, etc.

## Graph mapping

The intended graph spine is:

```text
(:Artifact)-[:CONTAINS]->(:ScriptUnit)
(:ScriptUnit)-[:DECLARES]->(:Function)
(:Function)-[:CALLS]->(:Function)
(:ScriptUnit)-[:REFERENCES]->(:Asset)
(:Observation)-[:EVIDENCE_FOR]->(:Interpretation)
(:Interpretation)-[:DESCRIBES]->(:SemanticEntity)
(:SemanticEntity)-[:EQUIVALENT_TO {dimension, confidence}]->(:SemanticEntity)
```

Graph records should retain repository commit + source hash so conclusions remain auditable.
