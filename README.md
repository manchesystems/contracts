# Manche Contracts

> Onchain evidence registry for analysis provenance.

**Manche Systems** · Understand What Connects.

## Overview

Manche Systems is designing dependency intelligence infrastructure for Robinhood Chain. This repository defines the scope of the Contracts component within the proposed Manche Dependency Protocol (MDP).

## Development status

Design specification / initial repository setup. Implementation, integration tests and production deployment are not established by this document. No working package, API endpoint or deployed contract is claimed here.

## Scope

- Commit report hashes and block references
- Associate signed evidence with the publishing verifier
- Support independently checkable record integrity

## Engineering plan

- [ ] Specify registry fields and authorization rules.
- [ ] Implement Solidity contracts and test access control.
- [ ] Review security before considering any deployment.

**Proposed stack:** Solidity / Foundry (proposed).

## Design principles

- Preserve chain and block provenance; distinguish observations from inference.
- Report missing data and unsupported capabilities rather than inventing results.
- Keep interfaces versioned and testable; do not treat analysis as a guarantee of security.

## Ecosystem

[core](https://github.com/manchesystems/core) · [graph](https://github.com/manchesystems/graph) · [signal](https://github.com/manchesystems/signal) · [web](https://github.com/manchesystems/web) · [lab](https://github.com/manchesystems/lab) · [contracts](https://github.com/manchesystems/contracts) · [sdk](https://github.com/manchesystems/sdk) · [cli](https://github.com/manchesystems/cli) · [mcp](https://github.com/manchesystems/mcp) · [indexer](https://github.com/manchesystems/indexer)

## Project

[GitHub](https://github.com/manchesystems) · [X](https://x.com/MancheSystemsHQ)

License terms are defined by applicable repository license files and third-party notices. Brand assets are not automatically licensed for reuse.
