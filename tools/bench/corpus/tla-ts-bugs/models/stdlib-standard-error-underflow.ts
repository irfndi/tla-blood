import dsemwd from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const tinyResiduals = () => {
  tested = true;
  result = String(dsemwd(4, 0, new Float64Array([2 ** -537, -(2 ** -537), -(2 ** -537), 2 ** -537]), 1));
  expected = "1.1113793747425387e-162";
};

export const unitResiduals = () => {
  tested = true;
  result = String(dsemwd(4, 0, new Float64Array([1, -1, -1, 1]), 1));
  expected = "0.5";
};

export const errorIsHalfScale = () => !tested || result === expected;
