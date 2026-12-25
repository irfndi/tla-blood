import rgba from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const greenOne = () => {
  tested = true;
  result = String(rgba([255, 1, 0])[0]);
  expected = "1";
};

export const greenZero = () => {
  tested = true;
  result = String(rgba([255, 0, 0])[0]);
  expected = "1";
};

export const unitRange = () => {
  tested = true;
  result = String(rgba([0.5, 1, 0])[0]);
  expected = "0.5";
};

export const redMatchesScale = () => !tested || result === expected;
