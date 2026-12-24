import { zhHK } from "./module.js";

const units = (s: string) => s.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const minimum = () => {
  tested = true;
  result = units(zhHK.components.MuiDataGrid.defaultProps.localeText.aggregationFunctionLabelMin);
  expected = units("最小值");
};

export const average = () => {
  tested = true;
  result = units(zhHK.components.MuiDataGrid.defaultProps.localeText.aggregationFunctionLabelAvg);
  expected = units("平均");
};

export const matchesAggregation = () => !tested || result === expected;
