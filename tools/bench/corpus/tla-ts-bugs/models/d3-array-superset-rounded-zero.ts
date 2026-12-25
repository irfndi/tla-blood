import superset from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const zeroFirst = () => {
  tested = true;
  result = String(superset([Math.round(-0.2), 1], [0, 1]));
  expected = "true";
};

export const oneFirst = () => {
  tested = true;
  result = String(superset([Math.round(-0.2), 1], [1, 0]));
  expected = "true";
};

export const includesBothTemperatures = () => !tested || result === expected;
