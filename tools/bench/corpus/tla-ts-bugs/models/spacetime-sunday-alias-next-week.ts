import spacetime from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shortSunday = () => {
  tested = true;
  result = String(spacetime(1704672000000, "UTC").day("Su").date());
  expected = "7";
};

export const fullSunday = () => {
  tested = true;
  result = String(spacetime(1704672000000, "UTC").day("sunday").date());
  expected = "7";
};

export const sameSunday = () => !tested || result === expected;
