import React, { useState } from "react";
import { Principal } from "@icp-sdk/core/principal";
import { token } from "../actors/token";

function Balance() {

  const [inputValue, setInput] = useState("");
  const [balanceResult, setBalance] = useState("");
  const [cryptoSymbol, setSymbol] = useState("");
  const [isHidden, setIsHidden] = useState(true);

  async function handleClick() {
    // console.log("Balance Button Clicked");
    console.log(inputValue);
    // Taking the value of the input field and converting it to a Principal type
    const principal = Principal.fromText(inputValue);
    console.log('principal: ', principal);

    await token.balanceOf(principal);
    const balance = await token.balanceOf(principal);
    console.log('balance: ', balance);
    setBalance(balance.toLocaleString());
    const cryptoSymbol = await token.getSymbol();
    console.log('symbol: ', cryptoSymbol);
    setSymbol(cryptoSymbol);
    setIsHidden(false);
  }


  return (
    <div className="window white">
      <label>Check account token balance:</label>
      <p>
        <input
          id="balance-principal-id"
          type="text"
          placeholder="Enter a Principal ID"
          value={inputValue}
          // Set the input value to the value of the input field from the event (e)
          // e.target.value is the value of the input field
          onChange={(e) => setInput(e.target.value)}
        />
      </p>
      <p className="trade-buttons">
        <button id="btn-request-balance" onClick={handleClick} >
          Check Balance
        </button>
      </p>
      {/* We need to change this to use useState to display the balance */}
      {/* <p>This account has a balance of XYZ.</p> */}
      <p hidden={isHidden}>This account has a balance of {balanceResult} {cryptoSymbol}.</p>
    </div>
  );
}

export default Balance;
