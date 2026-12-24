import bigRat from "./module.js";

let tested = false;
let rounded = "";
let expected = "";

export const checkFloor = () => {
  tested = true;
  rounded = [bigRat(-1, 2).floor(), bigRat(-1, 2).ceil(), bigRat("-0.7").round()].join(" ");
  expected = "-1/1 0/1 -1/1";
};

export const checkPositive = () => {
  tested = true;
  rounded = [bigRat(1, 2).floor(), bigRat(1, 2).ceil(), bigRat("0.7").round()].join(" ");
  expected = "0/1 1/1 1/1";
};

export const floorNeverExceedsValue = () => !tested || rounded === expected;
