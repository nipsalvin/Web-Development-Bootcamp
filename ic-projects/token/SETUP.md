# Token project setup (skeleton)

Short guide to recreate or understand how this project reached a runnable **skeleton**: Motoko canister builds with `icp`, webpack frontend serves, UI stubs in place. Day-to-day faucet/balance commands live in [`README.md`](./README.md). Broader IC tooling setup: [`../README.md`](../README.md).

## What “skeleton” means here

| Piece | State |
|---|---|
| `icp.yaml` + `mops.toml` | Present — `icp` can build/deploy |
| `src/token/main.mo` | Empty — fill in token logic next |
| React UI (`Faucet`, `Balance`, `Transfer`, …) | Stubs — no canister calls yet |
| Packages | Modern `@icp-sdk/*` + React 19 + webpack 5 |
| Local run | `icp network start -d` → `icp deploy` → `npm start` |

---

## Prerequisites (cold clone)

On WSL/Ubuntu:

1. **Homebrew**, **`icp` CLI**, **`mops`** (usually via brew / icp tooling).
2. **Node.js 22+** (this project’s webpack / `@icp-sdk` stack expects modern Node). Homebrew’s `node@22` is keg-only.

### Node 22 PATH gotcha (important)

Installing `node@22` does **not** replace the default `node` on PATH. Interactive WSL shells often load **`~/.bashrc`**, not only **`~/.profile`**.

If `node -v` shows v18 while you installed 22:

```bash
# Prefer for interactive bash (most WSL terminals)
echo 'export PATH="/home/linuxbrew/.linuxbrew/opt/node@22/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

node -v    # expect v22.x
which node # .../opt/node@22/bin/node
```

Putting the export only in `~/.profile` is easy to miss until a login shell. `icp deploy` also spawns npm in a subshell — fix PATH in the same terminal before deploy if engines warn about Node 18.

Optional: `brew unlink node@18` so 18 stops winning PATH races.

---

## Clone → run (already migrated tree)

From this directory:

```bash
export PATH="/home/linuxbrew/.linuxbrew/opt/node@22/bin:$PATH"   # if needed
npm install
mops install                 # uses mops.toml / mops.lock
icp network start -d
icp deploy
npm start                    # webpack-dev-server (often http://localhost:8080)
```

Stop when done:

```bash
icp network stop
# Ctrl+C the npm start terminal
```

Local `icp` network is **per project**; default port **8000** (not old dfx **4943**).

---

## Migration we applied (legacy dfx course → this skeleton)

Useful if you are rebuilding from an old zip or comparing to the original London App Brewery materials.

### 1. Project manifest for `icp`

`icp` does **not** treat `dfx.json` alone as enough. Added **`icp.yaml`**:

- Motoko canister `token` → recipe `@dfinity/motoko@…`
- Assets canister `token_assets` → `@dfinity/static-site@…` building into `dist/token_assets`

Legacy `dfx.json` may still exist; day-to-day use is **`icp`**.

### 2. Motoko package manager

Added **`mops.toml`** (and commit **`mops.lock`**):

```toml
[toolchain]
moc = "1.9.0"

[canisters.token]
main = "src/token/main.mo"

[dependencies]
base = "0.16.0"
```

Then `mops install`. Without this, `icp deploy` fails with `mops.toml not found`.

### 3. npm packages

Replaced deprecated `@dfinity/agent|candid|principal|identity|auth-client|authentication` with:

- `@icp-sdk/core` — agent, candid, principal, identity  
- `@icp-sdk/auth` — AuthClient / II (`import … from "@icp-sdk/auth/client"`)

Also: React 19 (`createRoot` in `index.jsx`), webpack 5 toolchain, TypeScript 5. Removed unused `react-scripts`, `lit-html`, `@material-ui/*`.

Prefer **`webpack-dev-server@5`** on mixed Node setups; v6 wants Node ≥ 22.15 and breaks on Node 18 (`styleText` from `node:util`).

Do **not** use `npm audit fix --force` — it downgrades webpack tooling to unusable versions.

### 4. Frontend build scripts

Old `copy:types` rsynced from `.dfx/**/canisters` (dfx-only). `icp` never creates that tree, so build failed (rsync exit 23).

Current approach:

```json
"copy:types": "mkdir -p src/declarations"
```

(`prebuild` / `prestart` still call it.) Wire real declarations later the `icp` / `@icp-sdk` way when the backend exists.

### 5. Webpack canister env

`webpack.config.js` used to crash when no canister ID JSON existed (`Object.entries(undefined)`). Guard with an empty object when config is missing so the first `icp deploy` / `npm start` can run before IDs exist.

### 6. Git ignore

Ignore **`.icp/cache/`** and **`.mops/`**. **Commit** `mops.toml` and `mops.lock`. See [`.gitignore`](./.gitignore) and the repo root `.gitignore` (`**/.icp/cache/`).

---

## Layout (skeleton)

```text
token/
├── icp.yaml              # icp project manifest
├── mops.toml / mops.lock # Motoko deps
├── dfx.json              # legacy; optional reference
├── package.json          # @icp-sdk + webpack frontend
├── webpack.config.js
├── src/
│   ├── token/main.mo     # backend (empty stub)
│   └── token_assets/     # React UI + assets
├── SETUP.md              # this file
└── README.md             # ops: balance, faucet charge, mainnet
```

---

## Next steps (past skeleton)

1. Implement Motoko in `src/token/main.mo` (balances, transfer, faucet).
2. Generate/bind declarations and call the canister from the React components.
3. Use `@icp-sdk/auth/client` for Internet Identity where the course needs it.
4. Follow [`README.md`](./README.md) for principal / transfer / mainnet flows.
