# Check your Balance

1. Find out your principal id:

```
icp identity principal
```

2. Save it somewhere.

e.g. My principal id is: dwm5v-eddg4-pom5p-b3w34-ikyi5-pqrmx-6avgd-a6bhk-7ecsj-buamv-mqe


3. Format and store it in a command line variable:
```
OWNER_PUBLIC_KEY="principal \"$(icp identity principal)\""
```

4. Check that step 3 worked by printing it out:
```
echo $OWNER_PUBLIC_KEY
```

5. Check the owner's balance:
```
icp canister call token balanceOf "( $OWNER_PUBLIC_KEY )"
```

# Charge the Canister


1. Check canister ID:
```
icp canister status token --id-only
```

2. Save canister ID into a command line variable:
```
CANISTER_PUBLIC_KEY="principal \"$(icp canister status token --id-only)\""
```

3. Check canister ID has been successfully saved:
```
echo $CANISTER_PUBLIC_KEY
```

4. Transfer half a billion tokens to the canister Principal ID:
```
icp canister call token transfer "($CANISTER_PUBLIC_KEY, 500_000_000)"
```

# Deploy the Project to the Live IC Network

1. Create and deploy canisters:

```
icp deploy -e ic
```

2. Check the live canister ID:
```
icp canister status token --id-only -e ic
```

3. Save the live canister ID to a command line variable:
```
LIVE_CANISTER_KEY="principal \"$(icp canister status token --id-only -e ic)\""
```

4. Check that it worked:
```
echo $LIVE_CANISTER_KEY
```

5. Transfer some tokens to the live canister:
```
icp canister call token transfer "($LIVE_CANISTER_KEY, 50_000_000)" -e ic
```

6. Get live canister front-end id:
```
icp canister status token_assets --id-only -e ic
```
7. Copy the id from step 6 and add .raw.ic0.app to the end to form a URL.
e.g. zdv65-7qaaa-aaaai-qibdq-cai.raw.ic0.app
