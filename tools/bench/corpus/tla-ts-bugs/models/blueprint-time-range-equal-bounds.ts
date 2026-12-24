import { isTimeInRange } from "./module.js";

let tested = false;
let result = false;
let expected = false;

const at = (hour: number) => new Date(2025, 0, 1, hour);

export const oneHourLater = () => {
  tested = true;
  result = isTimeInRange(at(10), at(9), at(9));
  expected = false;
};

export const atDeparture = () => {
  tested = true;
  result = isTimeInRange(at(9), at(9), at(9));
  expected = true;
};

export const matchesSingleTime = () => !tested || result === expected;
