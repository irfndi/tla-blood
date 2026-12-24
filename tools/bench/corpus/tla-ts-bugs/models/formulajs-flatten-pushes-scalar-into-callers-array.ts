import { AVERAGE } from "./module.js";

let tested = false;
let secondAverage = "";

export const averageRangeAndScalarTwice = () => {
  tested = true;
  const range = [1, 2, 3];
  AVERAGE(range, 10);
  secondAverage = String(AVERAGE(range, 10));
};

export const averageTwoRangesTwice = () => {
  tested = true;
  const range = [1, 2, 3];
  AVERAGE(range, [10]);
  secondAverage = String(AVERAGE(range, [10]));
};

export const secondCallMatchesFirst = () => !tested || secondAverage === "4";
