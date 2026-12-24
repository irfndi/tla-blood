import { Contrast } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const solveContrast = () => {
  tested = true;
  result = [Contrast.lighter(0, 21), Contrast.darker(100, 21)].join(",");
  expected = "100,0";
};

export const endpointFallbacks = () => {
  tested = true;
  result = [Contrast.lighterUnsafe(0, 21), Contrast.darkerUnsafe(100, 21)].join(",");
  expected = "100,0";
};

export const findsEndpoints = () => !tested || result === expected;
