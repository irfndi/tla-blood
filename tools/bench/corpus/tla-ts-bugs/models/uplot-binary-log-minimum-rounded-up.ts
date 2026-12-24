import { rangeLog } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const belowPower = () => {
  tested = true;
  result = rangeLog(562949953421311, 1125899906842624, 2, true).join(",");
  expected = "281474976710656,1125899906842624";
};

export const exactPower = () => {
  tested = true;
  result = rangeLog(562949953421312, 1125899906842624, 2, true).join(",");
  expected = "562949953421312,1125899906842624";
};

export const enclosingPowers = () => !tested || result === expected;
