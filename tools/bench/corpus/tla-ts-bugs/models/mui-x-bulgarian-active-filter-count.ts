import { bgBG } from "./module.js";

const units = (s: string) => s.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const twoFilters = () => {
  tested = true;
  result = units(bgBG.components.MuiDataGrid.defaultProps.localeText.toolbarFiltersTooltipActive(2));
  expected = units("2 активни филтъра");
};

export const oneFilter = () => {
  tested = true;
  result = units(bgBG.components.MuiDataGrid.defaultProps.localeText.columnHeaderFiltersTooltipActive(1));
  expected = units("1 активен филтър");
};

export const showFilters = () => {
  tested = true;
  result = units(bgBG.components.MuiDataGrid.defaultProps.localeText.toolbarFiltersTooltipShow);
  expected = units("Покажи Филтрите");
};

export const matchesFilterCount = () => !tested || result === expected;
