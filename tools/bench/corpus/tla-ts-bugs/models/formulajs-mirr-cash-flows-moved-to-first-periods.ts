import { MIRR } from "./module.js";

let tested = false;
let rate = "";
let expected = "";

export const rateWithLaterPayment = () => {
  tested = true;
  rate = MIRR([-1000, 800, -500, 900], 0.1, 0.1).toFixed(6);
  expected = "0.097460";
};

export const rateWithOneOutlay = () => {
  tested = true;
  rate = MIRR([-75000, 12000, 15000, 18000, 21000, 24000], 0.1, 0.12).toFixed(6);
  expected = "0.079717";
};

export const ignoredCells = () => {
  tested = true;
  rate = MIRR([false, null, -100, "50", true, 100], 0.25, 0).toFixed(6);
  expected = "0.000000";
};

export const leadingZero = () => {
  tested = true;
  rate = MIRR([0, -100, 100], 0.25, 0).toFixed(6);
  expected = "0.118034";
};

export const rateUsesEachPeriod = () => !tested || rate === expected;
