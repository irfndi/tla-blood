import Two from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const affineEntries = () => {
  tested = true;
  result = String(new Two.Matrix(1, 0, 3, 0, 1, 4).multiply(1, 2)[2]);
  expected = "1";
};

export const completeMatrix = () => {
  tested = true;
  result = String(new Two.Matrix([1, 0, 3, 0, 1, 4, 0, 0, 1]).multiply(1, 2)[2]);
  expected = "1";
};

export const pointWeight = () => !tested || result === expected;
