import { fraq } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoPlaces = () => {
  tested = true;
  result = fraq("1.50").toAscii();
  expected = "1 1/2";
};

export const onePlace = () => {
  tested = true;
  result = fraq("1.5").toAscii();
  expected = "1 1/2";
};

export const labelMatchesMeasurement = () => !tested || result === expected;
