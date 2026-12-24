import { csCZ } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const choosePeriod = () => {
  tested = true;
  result = csCZ.components.MuiLocalizationProvider.defaultProps.localeText.selectViewText("meridiem");
  expected = "Vyberte dop./odp.";
};

export const chooseHours = () => {
  tested = true;
  result = csCZ.components.MuiLocalizationProvider.defaultProps.localeText.selectViewText("hours");
  expected = "Vyberte Hodiny";
};

export const promptMatchesView = () => !tested || result === expected;
