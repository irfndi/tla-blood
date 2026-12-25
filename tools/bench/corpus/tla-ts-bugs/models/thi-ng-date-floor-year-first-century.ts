import { floorYear } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const firstCentury = () => {
  tested = true;
  result = String(floorYear(-60824476800000));
  expected = "-60841756800000";
};

export const modernYear = () => {
  tested = true;
  result = String(floorYear(1709164800000));
  expected = "1704067200000";
};

export const sameYearStart = () => !tested || result === expected;
