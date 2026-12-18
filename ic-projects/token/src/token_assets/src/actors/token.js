import { Actor, HttpAgent } from "@icp-sdk/core/agent";
import { safeGetCanisterEnv } from "@icp-sdk/core/agent/canister-env";
import { idlFactory } from "../bindings/token/declarations/token.did.js";

const env = safeGetCanisterEnv();
const canisterId =
  env?.["PUBLIC_CANISTER_ID:token"] ?? process.env.TOKEN_CANISTER_ID;

const agent = HttpAgent.createSync(
  env
    ? { rootKey: env.IC_ROOT_KEY }
    : { host: "http://localhost:8000", shouldFetchRootKey: true }
);

export const token = Actor.createActor(idlFactory, { agent, canisterId });
