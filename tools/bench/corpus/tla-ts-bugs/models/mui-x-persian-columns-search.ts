import { faIR } from "./module.js";

const units = (text: string) => text.split("").map((c) => c.charCodeAt(0)).join(",");
let tested = false;
let result = "";
let expected = "";

export const emptyColumnSearch = () => {
  tested = true;
  result = units(faIR.components.MuiDataGrid.defaultProps.localeText.columnsManagementNoColumns);
  expected = "1576,1583,1608,1606,32,1587,1578,1608,1606";
};

export const emptyTable = () => {
  tested = true;
  result = units(faIR.components.MuiDataGrid.defaultProps.localeText.noRowsLabel);
  expected = "1576,1583,1608,1606,32,1587,1591,1585";
};

export const messageNamesMissingItems = () => !tested || result === expected;
