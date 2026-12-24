import fn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shifted = () => {
  tested = true;
  const x = new Float64Array([1]);
  const y = new Float64Array([6, 7]);
  const param = new Float64Array([0, 0, 2, -3, 0]);
  fn(1, x, 1, 0, y, 1, 1, param);
  result = String(x[0]) + "," + String(y[0]) + "," + String(y[1]);
  expected = "-20,6,9";
};

export const aligned = () => {
  tested = true;
  const x = new Float64Array([1]);
  const y = new Float64Array([6, 7]);
  const param = new Float64Array([0, 0, 2, -3, 0]);
  fn(1, x, 1, 0, y, 1, 0, param);
  result = String(x[0]) + "," + String(y[0]) + "," + String(y[1]);
  expected = "-17,8,7";
};

export const rotationMatchesSelection = () => !tested || result === expected;
