import { Calendar } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const leapMidpoint = () => {
  tested = true;
  result = new Calendar().fromYear(2000.5).toISOString().slice(0, 10);
  expected = "2000-07-02";
};

export const commonMidpoint = () => {
  tested = true;
  result = new Calendar().fromYear(2001.5).toISOString().slice(0, 10);
  expected = "2001-07-02";
};

export const midpointDate = () => !tested || result === expected;
