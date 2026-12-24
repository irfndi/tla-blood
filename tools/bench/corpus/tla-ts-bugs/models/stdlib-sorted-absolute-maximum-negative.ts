import dmaxabssorted from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const belowTarget = () => {
  tested = true;
  result = String(dmaxabssorted(1, new Float64Array([-3]), 1));
  expected = "3";
};

export const aboveTarget = () => {
  tested = true;
  result = String(dmaxabssorted(1, new Float64Array([3]), 1));
  expected = "3";
};

export const maximumIsMagnitude = () => !tested || result === expected;
