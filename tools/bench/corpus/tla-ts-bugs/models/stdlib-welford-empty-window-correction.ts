import nanvariancewd from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoSlots = () => {
  tested = true;
  result = String(nanvariancewd(2, -1, [NaN, NaN], 1));
  expected = "NaN";
};

export const oneSlot = () => {
  tested = true;
  result = String(nanvariancewd(2, -1, [NaN, NaN], 0));
  expected = "NaN";
};

export const emptySampleHasNoVariance = () => !tested || result === expected;
