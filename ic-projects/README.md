# Internet Computer Projects

Full-stack DApps on the Internet Computer using **Motoko** and **React** (or similar).

**Location:** `~/Web-Development-Bootcamp/ic-projects`

This hub uses the **`icp` CLI** (not legacy `dfx`).

| Doc | Purpose |
|---|---|
| [`README.md`](./README.md) (this file) | Shared setup, daily commands, all projects, token ops |
| [`SETUP.md`](./SETUP.md) | Token skeleton / migration deep-dive (dfx → icp, mops, `@icp-sdk`) |

---

## Prerequisites

### System
- **Windows 10/11** with WSL2 + **Ubuntu**
- **VS Code** (+ Motoko and Remote - WSL extensions)

### One-time installs (WSL)

**Homebrew:**
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew --version
```

**Node.js 22+** (required for `token` and modern `@icp-sdk` stacks; Homebrew `node@22` is keg-only):

```bash
brew install node@22
echo 'export PATH="/home/linuxbrew/.linuxbrew/opt/node@22/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
node -v    # expect v22.x
```

**PATH gotcha:** Interactive WSL shells usually load **`~/.bashrc`**, not only **`~/.profile`**. If `node -v` is still 18 after installing 22, fix PATH in bashrc (details also in [`SETUP.md`](./SETUP.md)). Optional: `brew unlink node@18`.

**ICP CLI:**
```bash
brew install icp
icp --version
```

**mops** (Motoko packages; needed for `token` and other mops-based projects):
```bash
# typically available after IC tooling / brew; then in a project:
mops --version
```

---

## Daily commands (`icp` vs `dfx`)

| Old (`dfx`) | New (`icp`) |
|---|---|
| `dfx start --background` | `icp network start -d` |
| `dfx stop` | `icp network stop` |
| `dfx deploy` | `icp deploy` |
| `dfx build` | `icp build` |
| `dfx new …` | `icp new …` |
| `dfx identity get-principal` | `icp identity principal` |
| `dfx canister id …` | `icp canister status … --id-only` |
| `dfx canister call …` | `icp canister call …` |
| `dfx generate` | **gone** → use `@icp-sdk/bindgen` |
| `dfx deploy --network ic` | `icp deploy -e ic` |

```bash
icp --help
icp canister --help
```

### Local run pattern

From a project directory:

```bash
export PATH="/home/linuxbrew/.linuxbrew/opt/node@22/bin:$PATH"   # if needed
npm install
icp network start -d
icp deploy
npm start
```

When finished:

```bash
icp network stop
# Ctrl+C npm start
```

- Local network is **per project** (not one global replica).
- Default replica port: **8000** (not dfx’s **4943**).
- Frontend: often **http://localhost:3000** (Vite) or **http://localhost:8080** (webpack).

---

## Projects

| Project | Role | Frontend | Notes |
|---|---|---|---|
| [`hello`](./hello/) | Starter greet DApp | varies | `icp canister call hello greet "World"` |
| [`dbank`](./dbank/) | Simple bank | Vite ~3000 | Logs: `icp canister logs dbank_backend --follow` |
| [`dkeeper`](./dkeeper/) | Notes keeper | Vite ~3000 | Logs: `icp canister logs dkeeper_backend --follow` |
| [`token`](./token/) | Custom token / faucet | webpack ~8080 | Skeleton + ops below; migration: [`SETUP.md`](./SETUP.md) |

Create a new app:

```bash
cd ~/Web-Development-Bootcamp/ic-projects
icp new my-app
cd my-app
npm install
```

### Typical layout

```text
my-project/
├── icp.yaml                 # icp manifest (required for icp CLI)
├── mops.toml / mops.lock    # when using Motoko via mops
├── dfx.json                 # legacy; optional
├── package.json
└── src/
    ├── *_backend/ or token/ # Motoko
    └── *_frontend/ or *_assets/
```

---

## Token ops

Run from `ic-projects/token` after `icp deploy`. Skeleton / package migration: [`SETUP.md`](./SETUP.md).

### Check balance

```bash
icp identity principal
OWNER_PUBLIC_KEY="principal \"$(icp identity principal)\""
echo $OWNER_PUBLIC_KEY
icp canister call token balanceOf "( $OWNER_PUBLIC_KEY )"
```

### Charge the canister

```bash
icp canister status token --id-only
CANISTER_PUBLIC_KEY="principal \"$(icp canister status token --id-only)\""
echo $CANISTER_PUBLIC_KEY
icp canister call token transfer "($CANISTER_PUBLIC_KEY, 500_000_000)"
```

### Deploy to mainnet

```bash
icp deploy -e ic
LIVE_CANISTER_KEY="principal \"$(icp canister status token --id-only -e ic)\""
icp canister call token transfer "($LIVE_CANISTER_KEY, 50_000_000)" -e ic
icp canister status token_assets --id-only -e ic
# URL: <canister-id>.raw.ic0.app
```

---

## Frontend env note

If you host a frontend without ICP tooling, avoid fetching the root key in production:

- set `DFX_NETWORK` to `ic` (Webpack), or
- override declarations env, or
- use a custom `createActor`.

---

## Resources

- [Internet Computer docs](https://internetcomputer.org/docs/current/developer-docs/)
- [Motoko language guide](https://internetcomputer.org/docs/current/motoko/main/motoko)
- [Quick start / local deploy](https://internetcomputer.org/docs/current/developer-docs/setup/deploy-locally)

Happy building.
