import { linear } from "./package/src/interpolation.js";

let tested = false;
let result = "";
let expected = "";

export const lastSample = () => {
  tested = true;
  result = String(linear(2451547, 2451545, 2451547, [10, 12, 18]));
  expected = "18";
};

export const firstInterval = () => {
  tested = true;
  result = String(linear(2451545.5, 2451545, 2451547, [10, 12, 18]));
  expected = "11";
};

export const matchesTable = () => !tested || result === expected;
