import { lag } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const previousAverage = () => {
  tested = true;
  result = String(lag((d, i) => d.total / (i + 1))([{total: 8}, {total: 12}])[1]);
  expected = "8";
};

export const previousTotal = () => {
  tested = true;
  result = String(lag("total")([{total: 8}, {total: 12}])[1]);
  expected = "8";
};

export const firstDayAverage = () => !tested || result === expected;
