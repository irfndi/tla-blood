import { lcm } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nestedPeriods = () => {
  tested = true;
  result = String(lcm(100000001, 200000002));
  expected = "200000002";
};

export const overlappingPeriods = () => {
  tested = true;
  result = String(lcm(12, 18));
  expected = "36";
};

export const firstCommonTick = () => !tested || result === expected;
