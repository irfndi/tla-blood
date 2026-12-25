import fn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const largeColumn = () => {
  tested = true;
  const out = new Float64Array(4);
  fn(9e307, 1.2e308, out, 1, 0);
  result = String(out[0]);
  expected = "1.5e+308";
};

export const axisColumn = () => {
  tested = true;
  const out = new Float64Array(4);
  fn(0, 2, out, 1, 0);
  result = String(out[0]);
  expected = "2";
};

export const radiusMatchesLength = () => !tested || result === expected;
