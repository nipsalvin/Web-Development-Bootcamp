# `token`

Token faucet / transfer DApp on the Internet Computer. Use the **`icp` CLI** for local and mainnet workflows.

**First-time / skeleton setup** (Node 22, `icp.yaml`, mops, package migration): see [`SETUP.md`](./SETUP.md).

## Daily commands (`icp`)

| Old (`dfx`) | New (`icp`) |
|---|---|
| `dfx start --background` | `icp network start -d` |
| `dfx stop` | `icp network stop` |
| `dfx deploy` | `icp deploy` |
| `dfx build` | `icp build` |
| `dfx identity get-principal` | `icp identity principal` |
| `dfx canister id …` | `icp canister status … --id-only` |
| `dfx canister call …` | `icp canister call …` |
| `dfx deploy --network ic` | `icp deploy -e ic` |

## Running locally

From `ic-projects/token`:

```bash
npm install
icp network start -d
icp deploy
npm start
```

When finished:

```bash
icp network stop
```

The local network is **per project**. Default port is **8000** (not dfx’s **4943**).

---

## Check your balance

1. Find your principal id:

```bash
icp identity principal
```

2. Save it somewhere.

Example principal: `gbdev-tyqsv-hnvqv-7mgz4-4kcfl-wbv6x-6khez-y56gq-uohqs-quomc-uqe`

3. Format and store it in a shell variable:

```bash
OWNER_PUBLIC_KEY="principal \"$(icp identity principal)\""
```

4. Confirm the variable:

```bash
echo $OWNER_PUBLIC_KEY
```

5. Check the owner's balance:

```bash
icp canister call token balanceOf "( $OWNER_PUBLIC_KEY )"
```

---

## Charge the canister

1. Check the canister id:

```bash
icp canister status token --id-only
```

2. Save it into a shell variable:

```bash
CANISTER_PUBLIC_KEY="principal \"$(icp canister status token --id-only)\""
```

3. Confirm:

```bash
echo $CANISTER_PUBLIC_KEY
```

4. Transfer half a billion tokens to the canister principal:

```bash
icp canister call token transfer "($CANISTER_PUBLIC_KEY, 500_000_000)"
```

---

## Deploy to the live IC network

1. Create and deploy canisters:

```bash
icp deploy -e ic
```

2. Check the live canister id:

```bash
icp canister status token --id-only -e ic
```

3. Save the live canister id:

```bash
LIVE_CANISTER_KEY="principal \"$(icp canister status token --id-only -e ic)\""
```

4. Confirm:

```bash
echo $LIVE_CANISTER_KEY
```

5. Transfer some tokens to the live canister:

```bash
icp canister call token transfer "($LIVE_CANISTER_KEY, 50_000_000)" -e ic
```

6. Get the live frontend (assets) canister id:

```bash
icp canister status token_assets --id-only -e ic
```

7. Copy that id and append `.raw.ic0.app` to form a URL.

Example: `zdv65-7qaaa-aaaai-qibdq-cai.raw.ic0.app`
