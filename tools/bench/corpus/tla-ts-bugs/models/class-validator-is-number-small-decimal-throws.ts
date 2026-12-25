import { isNumber } from "./module.js";

let tested = false;
let result = "";
let shortResult = "";
let didCheckShortDecimal = false;

export const checkSmallDecimal = () => {
  tested = true;
  try {
    result = String(isNumber(0.0000001, { maxDecimalPlaces: 2 }));
  } catch (error) {
    result = error.constructor.name;
  }
};

export const checkShortDecimal = () => {
  didCheckShortDecimal = true;
  shortResult = String(isNumber(0.25, { maxDecimalPlaces: 2 }));
};

export const countsDecimalPlaces = () =>
  (!tested || result === "false") && (!didCheckShortDecimal || shortResult === "true");
