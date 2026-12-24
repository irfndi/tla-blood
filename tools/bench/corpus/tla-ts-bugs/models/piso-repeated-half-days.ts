import { parseDuration } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const threeShifts = () => {
  tested = true;
  result = String(parseDuration("P0.5D").toMilliseconds(undefined, 3));
  expected = "129600000";
};

export const oneShift = () => {
  tested = true;
  result = String(parseDuration("P0.5D").toMilliseconds());
  expected = "43200000";
};

export const shiftLengthMatches = () => !tested || result === expected;
