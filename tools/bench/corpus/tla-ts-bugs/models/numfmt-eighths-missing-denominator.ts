import { formatValue } from "./package/src/formatNumber.ts";
import { prepareFormatterData } from "./package/src/prepareFormatterData.ts";
import { defaultOptions } from "./package/src/options.ts";

let tested = false;
let result = "";
let expected = "";

export const wholeInch = () => {
  tested = true;
  result = formatValue(1, prepareFormatterData("0 0/8"), defaultOptions);
  expected = "1 0/8";
};

export const quarterOver = () => {
  tested = true;
  result = formatValue(1.25, prepareFormatterData("0 0/8"), defaultOptions);
  expected = "1 2/8";
};

export const completeEighths = () => !tested || result === expected;
