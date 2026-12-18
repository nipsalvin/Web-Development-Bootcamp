import Principal "mo:base/Principal";
import HashMap "mo:base/HashMap";
import Debug "mo:base/Debug"; // For live logging use icp canister logs <canister-name> -- follow with the text you want to log
import Iter "mo:base/Iter";

persistent actor Token {
    // Create an owner variable that is a Principal type and is initialized to the text
    // Convert the text "dwm5v-eddg4-pom5p-b3w34-ikyi5-pqrmx-6avgd-a6bhk-7ecsj-buamv-mqe" to a Principal type
    let owner : Principal = Principal.fromText("dwm5v-eddg4-pom5p-b3w34-ikyi5-pqrmx-6avgd-a6bhk-7ecsj-buamv-mqe");
    // This will be the total supply of the token
    let totalSupply : Nat = 1000000000;
    // This will be the symbol of the token
    let symbol : Text = "NIPS";

    // Create an array to save the stable balances
    // stable var balanceEntries : [(Principal, Nat)] = [];
    // You don't have to user 'stable' keyword for the array, because it is already stable by default
    var balanceEntries : [(Principal, Nat)] = [];

    // Create a balance that associates a Principal with a Nat (number of tokens)
    // We initialize the HashMap with a size of 1, principal.equal and principal.hash are the equality and hash functions for the Principal type
    private transient var balances = HashMap.HashMap<Principal, Nat>(1, Principal.equal, Principal.hash);
    // Incase of a new canister, the balances HashMap will be empty, so we need to put the owner's balance
    if (balances.size() < 1) {
        Debug.print(debug_show("Putting total supply to owner's balance"));
        balances.put(owner, totalSupply);
    };

    // This is removed because it is already done in the postupgrade function
    // balances.put(owner, totalSupply);
    
    public query func balanceOf(who: Principal) : async Nat {
        Debug.print(debug_show(who));
        // if (balances.get(who) == null) {
        //     return 0;
        // } else {
        //     // returns ?Nat which is an optional Nat
        //     return balances.get(who);
        // }
        // switch is a pattern matching statement
        let balance : Nat = switch (balances.get(who)) {
            case null 0; // if the balance is null, return 0
            case (?result) result; // if the balance is not null, return the result
        };
        return balance;
    };

    public query func getSymbol() : async Text {
        return symbol;
    };

    public shared(msg) func payOut() : async Text {
        Debug.print(debug_show(msg.caller));
        if ( balances.get(msg.caller) == null) {
            let amount : Nat = 10000;
            let result = await transfer(msg.caller, amount);
            Debug.print(debug_show("10000 sent"));
            return result;
        } else {
            return "Already claimed";
        }
    };

    public shared(msg) func transfer(to: Principal, amount: Nat) : async Text {
        // We need to subtract the amount from the caller's balance
        // Add it to the recipient's balance
        let fromBalance = await balanceOf(msg.caller);
        if (fromBalance > amount) {
            let newFromBalance : Nat = fromBalance - amount;
            balances.put(msg.caller, newFromBalance);

            let toBalance = await balanceOf(to);
            let newToBalance : Nat = toBalance + amount;
            balances.put(to, newToBalance);

            Debug.print(debug_show("Transferred " # debug_show(amount) # " from " # debug_show(Principal.toText(msg.caller)) # " to " # debug_show(Principal.toText(to))));

            return "Success";
        } else {
            return "Insufficient balance";
        }
        
    };

    system func preupgrade() {
        Debug.print(debug_show("Preupgrade"));
        balanceEntries := Iter.toArray(balances.entries()); // .entries() iterates over the HashMap and returns an iterator of tuples
    };

    system func postupgrade() {
        Debug.print(debug_show("Postupgrade"));
        balances := HashMap.fromIter<Principal, Nat>(balanceEntries.vals(), 1, Principal.equal, Principal.hash); // .fromIter() creates a HashMap from an iterator of tuples
        // balances.put(owner, totalSupply);
        if (balances.size() < 1) {
            balances.put(owner, totalSupply);
        }
    };
}
