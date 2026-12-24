import { mul } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const emptyShipment = () => {
  tested = true;
  result = String(mul(0, [2, 3]));
  expected = "0";
};

export const onePallet = () => {
  tested = true;
  result = String(mul(1, [2, 3]));
  expected = "6";
};

export const productUsesInitialValue = () => !tested || result === expected;
