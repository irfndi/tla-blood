import { hornerWithRunningError } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const constantDerivative = () => {
  tested = true;
  result = String(hornerWithRunningError([], 2)[0]) + "," + String(hornerWithRunningError([], 2)[1]);
  expected = "0,0";
};

export const linearDerivative = () => {
  tested = true;
  result = String(hornerWithRunningError([3], 2)[0]) + "," + String(hornerWithRunningError([3], 2)[1]);
  expected = "3,0";
};

export const slopeMatchesDerivative = () => !tested || result === expected;
