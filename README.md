# Token descriptor (onchain metadata)

Solidity contracts that produce **fully onchain** ERC-721–style `tokenURI` output: a Base64-encoded `data:application/json` document whose `image` field is an inline SVG generated from protocol state.

## Why this repository exists

This code was extracted from the broader **Pasanaku** (rotating savings) work. The live protocol is **no longer** hosting or generating all NFT metadata entirely onchain. This repository keeps the **token descriptor** implementation as a **standalone Foundry** project—for reference, audits, or reuse—without pulling in the full protocol monorepo.

## Architecture

- **[`TokenDescriptor`](src/metadata/TokenDescriptor.sol)** — `tokenURI(IPasanaku.RotatingSavings)` builds JSON `name`, `description`, `attributes`, and an `image` data URI. It selects **[`LayoutEnded`](src/metadata/layouts/LayoutEnded.sol)** vs **[`LayoutOngoing`](src/metadata/layouts/LayoutOngoing.sol)** using `rs.ended`.
- **[`LibLayoutUtils`](src/utils/LibLayoutUtils.sol)** — shared layout helpers (decimals, copies, formatting).
- **[`IERC20Metadata`](src/interfaces/IERC20Metadata.sol)** — used by layouts for asset symbol display.

[`script/Deploy.s.sol`](script/Deploy.s.sol) deploys both layout contracts, then `TokenDescriptor` with their addresses.

Contracts are licensed under **AGPL-3.0** (see SPDX headers in source files).

## Requirements

- [Foundry](https://book.getfoundry.sh/getting-started/installation) (`forge`, `anvil`, `cast`)
- Dependencies: Git submodules under `lib/` (`forge-std`, `solady`). After clone:

```shell
git submodule update --init --recursive
```

## Usage

### Build

```shell
forge build
```

### Test

```shell
forge test
```

### Format

```shell
forge fmt
```

### Gas snapshots

```shell
forge snapshot
```

### Deploy

Use [`script/Deploy.s.sol`](script/Deploy.s.sol). Prefer a hardware wallet or a private key supplied via environment variables (for example `ETH_PRIVATE_KEY`)—do not commit secrets.

```shell
forge script script/Deploy.s.sol:Deploy --rpc-url "$RPC_URL" --broadcast
```

Add `--verify` and etherscan-style flags if you publish contract source. See the [Foundry book](https://book.getfoundry.sh/reference/cli/forge/script) for wallet and verification options.

### Local node

```shell
anvil
```

### Help

```shell
forge --help
cast --help
anvil --help
```

## GitHub repository description (copy-paste)

GitHub’s **About** description field allows up to **350 characters**. Use either string below.

**Short (About subtitle):**

```
onchain NFT metadata in Solidity: Base64 JSON + SVG for Pasanaku-style rotating savings. Foundry; archival repo.
```

**Full (up to 350 characters):**

```
Foundry Solidity contracts that generate fully onchain NFT metadata (Base64 JSON tokenURI with inline SVG) from rotating-savings state. Originally built for Pasanaku; preserved here for reference and audits after the protocol stopped relying on fully onchain metadata generation.
```

Verify the full line still fits if you edit wording; truncate or shorten if GitHub shows an error.
