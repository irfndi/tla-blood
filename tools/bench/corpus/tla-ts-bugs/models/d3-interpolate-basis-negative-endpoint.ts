import interpolateBasis from "./package/src/basis.js";

let tested = false;
let result = "";
let expected = "";

export const lastSample = () => {
  tested = true;
  result = String(interpolateBasis([7, 6, 5, 4, 3, 2, 1, 0])(1));
  expected = "0";
};

export const firstSample = () => {
  tested = true;
  result = String(interpolateBasis([0, 1, 2, 3, 4, 5, 6, 7])(0));
  expected = "0";
};

export const endpointIsZero = () => !tested || result === expected;
