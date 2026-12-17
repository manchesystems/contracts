![Manche Contracts](assets/banner.svg)

# Manche Contracts

Experimental append-only Solidity evidence registry. Authorized publishers commit a report hash with a source chain, block number and block hash. The registry records provenance and publisher identity; it does not verify correctness of reports or source-chain finality.

## Development

Install [Foundry](https://getfoundry.sh/) locally, then:

```sh
git clone https://github.com/manchesystems/contracts.git
cd contracts
forge build
forge test -vv
```

## Interface

- `setPublisher(address,bool)`: immutable owner authorizes or revokes publishers.
- `commit(uint64,uint64,bytes32,bytes32)`: authorized publisher commits evidence and receives a record ID.
- `getEvidence(bytes32)`: returns stored metadata or reverts for an unknown ID.

Records cannot be altered or deleted. The owner cannot be transferred in this baseline. Do not deploy without review, independent audit, and explicit authorization. No deployed address is claimed. Initial Solidity compilation and tests passed in [GitHub Actions](https://github.com/manchesystems/contracts/actions/runs/49949275664). Future changes must pass CI.

[Architecture](https://github.com/manchesystems/docs) · [Website](https://manchesystems.pro) · [X](https://x.com/MancheSystemsHQ)

[Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [License](LICENSE)
