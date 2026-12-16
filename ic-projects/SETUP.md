# Token project setup (skeleton)

Short guide to recreate or understand how **`token/`** reached a runnable **skeleton**: Motoko builds with `icp`, webpack frontend serves, UI stubs in place.

Shared tooling, daily `icp` commands, and token balance/charge/mainnet ops: [`README.md`](./README.md).

## What “skeleton” means here

| Piece | State |
|---|---|
| `token/icp.yaml` + `token/mops.toml` | Present — `icp` can build/deploy |
| `token/src/token/main.mo` | Empty — fill in token logic next |
| React UI (`Faucet`, `Balance`, `Transfer`, …) | Stubs — no canister calls yet |
| Packages | Modern `@icp-sdk/*` + React 19 + webpack 5 |
| Local run | From `token/`: `icp network start -d` → `icp deploy` → `npm start` |

---

## Prerequisites (cold clone)

Same as [`README.md`](./README.md): Homebrew, **`icp`**, **`mops`**, **Node.js 22+**.

### Node 22 PATH gotcha (important)

Installing `node@22` does **not** replace the default `node` on PATH. Interactive WSL shells often load **`~/.bashrc`**, not only **`~/.profile`**.

If `node -v` shows v18 while you installed 22:

```bash
echo 'export PATH="/home/linuxbrew/.linuxbrew/opt/node@22/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

node -v    # expect v22.x
which node # .../opt/node@22/bin/node
```

`icp deploy` spawns npm in a subshell — fix PATH in that terminal if engines warn about Node 18. Optional: `brew unlink node@18`.

---

## Clone → run (already migrated tree)

```bash
cd ~/Web-Development-Bootcamp/ic-projects/token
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

`icp` does **not** treat `dfx.json` alone as enough. Added **`token/icp.yaml`**:

- Motoko canister `token` → recipe `@dfinity/motoko@…`
- Assets canister `token_assets` → `@dfinity/static-site@…` building into `dist/token_assets`

Legacy `dfx.json` may still exist; day-to-day use is **`icp`**.

### 2. Motoko package manager

Added **`token/mops.toml`** (and commit **`mops.lock`**):

```toml
[toolchain]
moc = "1.9.0"

[canisters.token]
main = "src/token/main.mo"

[dependencies]
base = "0.16.0"
```

Then `mops install` from `token/`. Without this, `icp deploy` fails with `mops.toml not found`.

### 3. npm packages

Replaced deprecated `@dfinity/agent|candid|principal|identity|auth-client|authentication` with:

- `@icp-sdk/core` — agent, candid, principal, identity  
- `@icp-sdk/auth` — AuthClient / II (`import … from "@icp-sdk/auth/client"`)

Also: React 19 (`createRoot` in `index.jsx`), webpack 5 toolchain, TypeScript 5. Removed unused `react-scripts`, `lit-html`, `@material-ui/*`.

Prefer **`webpack-dev-server@5`** on mixed Node setups; v6 wants Node ≥ 22.15 and breaks on Node 18 (`styleText` from `node:util`).

Do **not** use `npm audit fix --force` — it downgrades webpack tooling to unusable versions.

### 4. Frontend build scripts

Old `copy:types` rsynced from `.dfx/**/canisters` (dfx-only). `icp` never creates that tree, so build failed (rsync exit 23).

Current approach in `token/package.json`:

```json
"copy:types": "mkdir -p src/declarations"
```

(`prebuild` / `prestart` still call it.) Wire real declarations later the `icp` / `@icp-sdk` way when the backend exists.

### 5. Webpack canister env

`token/webpack.config.js` used to crash when no canister ID JSON existed (`Object.entries(undefined)`). Guard with an empty object when config is missing so the first `icp deploy` / `npm start` can run before IDs exist.

### 6. Git ignore

Ignore **`.icp/cache/`** and **`.mops/`**. **Commit** `mops.toml` and `mops.lock`. See [`token/.gitignore`](./token/.gitignore) and the repo root `.gitignore` (`**/.icp/cache/`).

---

## Layout (skeleton)

```text
ic-projects/
├── README.md             # hub: setup, all projects, token ops
├── SETUP.md              # this file (token migration)
└── token/
    ├── icp.yaml
    ├── mops.toml / mops.lock
    ├── dfx.json              # legacy; optional reference
    ├── package.json
    ├── webpack.config.js
    └── src/
        ├── token/main.mo     # backend (empty stub)
        └── token_assets/     # React UI + assets
```

---

## Next steps (past skeleton)

1. Implement Motoko in `token/src/token/main.mo` (balances, transfer, faucet).
2. Generate/bind declarations and call the canister from the React components.
3. Use `@icp-sdk/auth/client` for Internet Identity where the course needs it.
4. Follow [`README.md`](./README.md) (Token ops) for principal / transfer / mainnet flows.
