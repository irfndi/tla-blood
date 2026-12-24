import { mul } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroDecay = () => {
  tested = true;
  result = mul(0, 0.75).take(3).join(",");
  expected = "0.75,0,0";
};

export const halfDecay = () => {
  tested = true;
  result = mul(0.5, 0.75).take(3).join(",");
  expected = "0.75,0.375,0.1875";
};

export const samplesFollowDecay = () => !tested || result === expected;
