import Mexp from "./module.js";

let tested = false;
let value = "";

export const checkNegativeExponent = () => {
  if (tested) return;
  tested = true;
  value = String(new Mexp().eval("1+2^-1"));
};

export const checkParenthesisedExponent = () => {
  if (tested) return;
  tested = true;
  value = String(new Mexp().eval("1+2^(-1)"));
};

export const negativeExponentIsApplied = () => !tested || value === "1.5";