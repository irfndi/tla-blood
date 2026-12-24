import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const read_nextYear = () => {
  tested = true;
  result = encodeURIComponent(locale.nextYear);
  expected = encodeURIComponent("Any següent");
};

export const read_nextMonth = () => {
  tested = true;
  result = encodeURIComponent(locale.nextMonth);
  expected = encodeURIComponent("Mes següent");
};

export const navigationNamesUnit = () => !tested || result === expected;
