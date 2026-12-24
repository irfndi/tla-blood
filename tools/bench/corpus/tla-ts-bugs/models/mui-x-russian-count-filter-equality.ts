import { ruRU } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const equalCount = () => {
  tested = true;
  result = ruRU.components.MuiDataGrid.defaultProps.localeText["headerFilterOperator="].split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1088,1072,1074,1077,1085";
};

export const unequalCount = () => {
  tested = true;
  result = ruRU.components.MuiDataGrid.defaultProps.localeText["headerFilterOperator!="].split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1085,1077,32,1088,1072,1074,1077,1085";
};

export const containsText = () => {
  tested = true;
  result = ruRU.components.MuiDataGrid.defaultProps.localeText.headerFilterOperatorContains.split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1089,1086,1076,1077,1088,1078,1080,1090";
};

export const labelMatchesComparison = () => !tested || result === expected;
