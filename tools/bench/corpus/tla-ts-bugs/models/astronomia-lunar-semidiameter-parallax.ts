import { Moon, semidiameter, moonTopocentric2 } from "./package/src/semidiameter.js";

let tested = false;
let result = "";
let expected = "";

export const atHorizon = () => {
  tested = true;
  try {
    result = String(moonTopocentric2(0.00257, 0));
  } catch (error) {
    result = error.name;
  }
  expected = "0.004520362552422959";
};

export const standardRadius = () => {
  tested = true;
  result = String(semidiameter(Moon, 0.00257));
  expected = "0.004520362552422959";
};

export const horizonRadius = () => !tested || result === expected;
