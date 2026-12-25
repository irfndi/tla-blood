import { beBY } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const select112 = () => {
  tested = true;
  result = encodeURIComponent(beBY.components.MuiDataGrid.defaultProps.localeText.footerRowSelected(112, String));
  expected = encodeURIComponent("112 абраных радкоў");
};

export const select12 = () => {
  tested = true;
  result = encodeURIComponent(beBY.components.MuiDataGrid.defaultProps.localeText.footerRowSelected(12, String));
  expected = encodeURIComponent("12 абраных радкоў");
};

export const select22 = () => {
  tested = true;
  result = encodeURIComponent(beBY.components.MuiDataGrid.defaultProps.localeText.footerRowSelected(22, String));
  expected = encodeURIComponent("22 абраных радка");
};

export const selectedRowsAgree = () => !tested || result === expected;
