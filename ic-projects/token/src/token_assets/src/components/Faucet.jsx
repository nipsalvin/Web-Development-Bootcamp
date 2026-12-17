import React, { useState } from "react";
import { token } from "../actors/token";

function Faucet() {

  // This is a state variable that is used to disable the button when the user has already claimed their tokens
  const [isDisabled, setIsDisabled] = useState(false); // This is a state variable that is used to disable the button when the user has already claimed their tokens
  const [buttonText, setButtonText] = useState("Gimme gimme"); // This is a state variable that is used to set the text of the button

  async function handleClick(event) {
    setIsDisabled(true);
    // await token.payOut();
    const result = await token.payOut();
    setButtonText(result);
    console.log(result);
    // setIsDisabled(false);
  }

  return (
    <div className="blue window">
      <h2>
        <span role="img" aria-label="tap emoji">
          🚰
        </span>
        Faucet
      </h2>
      <label>Get your free PinPin tokens here! Claim 10,000 PinPin Tokens to your account.</label>
      <p className="trade-buttons">
        <button 
          id="btn-payout" 
          onClick={handleClick} 
          disabled={isDisabled}
        >
          {buttonText}
        </button>
      </p>
    </div>
  );
}

export default Faucet;
