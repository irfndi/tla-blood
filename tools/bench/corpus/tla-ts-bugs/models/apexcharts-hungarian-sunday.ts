import hu from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sunday = () => {
  tested = true;
  result = hu.options.shortDays[0];
  expected = "V";
};

export const shortSaturday = () => {
  tested = true;
  result = hu.options.shortDays[6];
  expected = "Szo";
};

export const december = () => {
  tested = true;
  result = hu.options.months[11];
  expected = "december";
};

export const labelMatchesDate = () => !tested || result === expected;
