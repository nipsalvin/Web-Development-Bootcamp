# Internet Computer Projects

Full-stack decentralized apps (DApps) on the Internet Computer using **Motoko** for the backend and **React** (or similar) for the frontend.

**Projects live under:** `~/Web-Development-Bootcamp/ic-projects`

This guide uses the **`icp` CLI** (not legacy `dfx`).

---

## Prerequisites

### System requirements
- **Windows 10/11** with WSL2
- **Ubuntu** (via WSL)
- **VS Code**

---

## 1. Initial setup (one-time)

### Install WSL
```bash
wsl --install
```

Verify:
```bash
wsl --list --verbose
```

### Install VS Code
Download from: [https://code.visualstudio.com/](https://code.visualstudio.com/)

### Install VS Code extensions
1. **Motoko Language Extension**  
   [https://marketplace.visualstudio.com/items?itemName=dfinity-foundation.vscode-motoko](https://marketplace.visualstudio.com/items?itemName=dfinity-foundation.vscode-motoko)

2. **Remote - WSL**  
   [https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-wsl](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-wsl)

### Install development tools (in WSL / Ubuntu)

**Homebrew:**
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Follow the installer’s “Next steps” to add Homebrew to your `PATH`, then verify:
```bash
brew --version
```

**Node.js:**
```bash
brew install node
node --version
npm --version
```

**ICP CLI:**
```bash
brew install icp
icp --version
```

Upgrade later with:
```bash
brew upgrade icp
```

---

## 2. Project setup

### Create the projects folder
```bash
cd ~/Web-Development-Bootcamp
mkdir -p ic-projects
cd ic-projects
```

### Create a new DApp
```bash
icp new hello
cd hello
```

### Open in VS Code
```bash
explorer.exe .   # optional: open in Windows Explorer
code .
```

In VS Code:
1. Choose **Reopen in WSL** if prompted
2. Install the Remote - WSL extension in the WSL window if asked

### Install npm dependencies
```bash
npm install
```

---

## 3. Daily commands (`icp` vs old `dfx`)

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

Help:
```bash
icp --help
icp canister --help
```

---

## 4. Running an app locally

From a project directory (for example `hello`, `dkeeper`, `dbank`, or `token`):

```bash
icp network start -d    # -d = detached / background
icp deploy
npm start               # frontend (if the project has one)
```

When finished:
```bash
icp network stop
# Stop npm with Ctrl+C in the terminal running npm start
```

### Important differences from `dfx`
- The local network is **per project**, not one global replica.
- Default local port is **8000**, not dfx’s **4943**.
- Frontend dev servers are usually at **http://localhost:3000** (Vite/React templates) or **http://localhost:8080** (older webpack projects). Check that project’s README.

---

## 5. Testing a backend canister

Example for a `hello` backend with a `greet` method:
```bash
icp canister call hello greet "World"
```

Expected output (typical):
```text
("Hello, World!")
```

Canister names differ by project (`dkeeper_backend`, `dbank_backend`, `token`, etc.).

---

## 6. Project layout (typical)

```text
my-project/
├── src/
│   ├── *_backend/          # Motoko backend
│   └── *_frontend/         # Frontend (React, etc.)
├── icp.toml / dfx.json     # Project config (template-dependent)
├── package.json
└── README.md
```

Older course projects (for example `token`) may still use `dfx.json` and webpack; newer ones (`dkeeper`, `dbank`) are set up for `icp`.

---

## 7. Resources

- [Internet Computer docs](https://internetcomputer.org/docs/current/developer-docs/)
- [Motoko language guide](https://internetcomputer.org/docs/current/motoko/main/motoko)
- [Quick start / local deploy](https://internetcomputer.org/docs/current/developer-docs/setup/deploy-locally)

Per-project notes:
- [`dkeeper/README.md`](./dkeeper/README.md)
- [`dbank/README.md`](./dbank/README.md)
- [`token/README.md`](./token/README.md)

---

## Next steps

- Change backend Motoko in `src/.../main.mo` (or the backend package for that project)
- Update the frontend under `src/..._frontend` or `src/..._assets`
- Deploy to mainnet with `icp deploy -e ic` when you are ready

Happy building.
