import { Solar } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const yearEnd = () => {
  tested = true;
  try {
    result = String(Solar.fromJulianDay(2460310.499999).toYmdHms());
  } catch (error) {
    result = String(error.message);
  }
  expected = "2024-01-01 00:00:00";
};

export const dayBefore = () => {
  tested = true;
  try {
    result = String(Solar.fromJulianDay(2460309.499999).toYmdHms());
  } catch (error) {
    result = String(error.message);
  }
  expected = "2023-12-31 00:00:00";
};

export const roundedMidnight = () => !tested || result === expected;
