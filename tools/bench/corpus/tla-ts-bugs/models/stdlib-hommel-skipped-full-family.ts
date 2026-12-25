import padjust from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const unequalValues = () => {
  tested = true;
  result = padjust([0.75, 0.03125], "hommel").join(",");
  expected = "0.75,0.0625";
};

export const tiedValues = () => {
  tested = true;
  result = padjust([0.75, 0.75], "hommel").join(",");
  expected = "0.75,0.75";
};

export const adjustedPair = () => !tested || result === expected;
