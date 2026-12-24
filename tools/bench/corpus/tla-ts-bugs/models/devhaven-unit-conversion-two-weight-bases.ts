import { UNITS, CONVERSION_FACTORS } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const weightBases = () => {
  tested = true;
  result = UNITS.weight.filter(u => CONVERSION_FACTORS.weight[u].isBaseUnit).join(",");
  expected = "gram";
};

export const lengthBases = () => {
  tested = true;
  result = UNITS.length.filter(u => CONVERSION_FACTORS.length[u].isBaseUnit).join(",");
  expected = "meter";
};

export const matchesBaseUnit = () => !tested || result === expected;
