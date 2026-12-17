import React, { useState } from "react";
import { token } from "../actors/token";
import { Principal } from "@icp-sdk/core/principal";

function Transfer() {
  
  const [amount, setAmount] = useState("");
  const [recepientId, setId] = useState("");
  const [isDisabled, setIsDisabled] = useState(false);
  const [feedback, setFeedback] = useState("");
  const [isHidden, setIsHidden] = useState(true);

  async function handleClick() {
    setIsDisabled(true);
    setIsHidden(true);

    console.log("Transfer Button Clicked");
    console.log("Amount: ", amount);

    const recepient = Principal.fromText(recepientId);
    const amountToTransfer = Number(amount);
    const result = await token.transfer(recepient, amountToTransfer);

    console.log("Result: ", result);

    setFeedback(result);
    setIsHidden(false);
    setIsDisabled(false);
    setAmount("");
    setId("");
  }

  return (
    <div className="window white">
      <div className="transfer">
        <fieldset>
          <legend>To Account:</legend>
          <ul>
            <li>
              <input
                type="text"
                id="transfer-to-id"
                value={recepientId}
                onChange={(e) => setId(e.target.value)}
              />
            </li>
          </ul>
        </fieldset>
        <fieldset>
          <legend>Amount:</legend>
          <ul>
            <li>
              <input
                type="number"
                id="amount"
                value={amount}
                onChange={(e) => setAmount(e.target.value)}

              />
            </li>
          </ul>
        </fieldset>
        <p className="trade-buttons">
          <button 
            id="btn-transfer" 
            onClick={handleClick} 
            disabled={isDisabled}
          >
            Transfer
          </button>
        </p>
        <p hidden={isHidden}>{feedback}</p>
      </div>
    </div>
  );
}

export default Transfer;
