import Principal "mo:base/Principal";
import HashMap "mo:base/HashMap";
import Debug "mo:base/Debug";

persistent actor Token {
    // Create an owner variable that is a Principal type and is initialized to the text
    // Convert the text "2vxsx-fae" to a Principal type
    var owner : Principal = Principal.fromText("2vxsx-fae");
    // This will be the total supply of the token
    var totalSupply : Nat = 1000000000;
    // This will be the symbol of the token
    var symbol : Text = "NIPS";

    // Create a balance that associates a Principal with a Nat (number of tokens)
    // We initialize the HashMap with a size of 1, principal.equal and principal.hash are the equality and hash functions for the Principal type
    transient var balances = HashMap.HashMap<Principal, Nat>(1, Principal.equal, Principal.hash);

    balances.put(owner, totalSupply);
    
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
    }
}
