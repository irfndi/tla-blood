import { skSK } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const unsortLabel = () => {
  tested = true;
  result = skSK.components.MuiDataGrid.defaultProps.localeText.columnMenuUnsort.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "90,114,117,353,105,357,32,122,111,114,97,100,101,110,105,101";
};

export const sortTooltip = () => {
  tested = true;
  result = skSK.components.MuiDataGrid.defaultProps.localeText.columnHeaderSortIconLabel.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "90,111,114,97,100,105,357";
};

export const ascendingLabel = () => {
  tested = true;
  result = skSK.components.MuiDataGrid.defaultProps.localeText.columnMenuSortAsc.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "90,111,114,97,100,105,357,32,118,122,111,115,116,117,112,110,101";
};

export const labelMatchesSortAction = () => !tested || result === expected;
