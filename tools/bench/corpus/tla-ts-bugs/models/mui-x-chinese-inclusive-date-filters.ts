import { zhCN } from "./module.js";

const units = (text: string) => text.split("").map(character => character.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const onOrAfter = () => {
  tested = true;
  result = units(zhCN.components.MuiDataGrid.defaultProps.localeText.filterOperatorOnOrAfter);
  expected = units("在当前或后面");
};

export const onOrBefore = () => {
  tested = true;
  result = units(zhCN.components.MuiDataGrid.defaultProps.localeText.filterOperatorOnOrBefore);
  expected = units("在当前或前面");
};

export const strictAfter = () => {
  tested = true;
  result = units(zhCN.components.MuiDataGrid.defaultProps.localeText.filterOperatorAfter);
  expected = units("在后面");
};

export const dateLabelMatchesBoundary = () => !tested || result === expected;
