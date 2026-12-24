import { huHU } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const dayOfWeek = () => {
  tested = true;
  result = huHU.components.MuiLocalizationProvider.defaultProps.localeText["weekDay"].split("").map((character) => character.charCodeAt(0)).join(",");
  expected = "72,233,116,32,110,97,112,106,97";
};

export const dayOfMonth = () => {
  tested = true;
  result = huHU.components.MuiLocalizationProvider.defaultProps.localeText["day"].split("").map((character) => character.charCodeAt(0)).join(",");
  expected = "78,97,112";
};

export const labelMatchesSection = () => !tested || result === expected;
