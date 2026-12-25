import { formatValue } from "./package/src/formatNumber.ts";
import { prepareFormatterData } from "./package/src/prepareFormatterData.ts";
import { defaultOptions } from "./package/src/options.ts";

let tested = false;
let result = "";
let expected = "";

export const bigintCount = () => {
  tested = true;
  result = formatValue(1n, prepareFormatterData('[=1]0" item";0" items"', true), defaultOptions);
  expected = "1 item";
};

export const numberCount = () => {
  tested = true;
  result = formatValue(1, prepareFormatterData('[=1]0" item";0" items"', true), defaultOptions);
  expected = "1 item";
};

export const singularLabel = () => !tested || result === expected;
