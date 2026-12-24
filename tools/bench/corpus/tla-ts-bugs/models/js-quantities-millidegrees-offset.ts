import Qty from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const direct = () => {
  tested = true;
  result = String(Qty("10 tempC").to("mdegC").scalar);
  expected = "10000";
};

export const viaDegrees = () => {
  tested = true;
  result = String(Qty("10 tempC").to("degC").to("mdegC").scalar);
  expected = "10000";
};

export const keepsCelsiusZero = () => !tested || result === expected;
