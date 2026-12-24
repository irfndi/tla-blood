import { hrHR } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const midnight = () => {
  tested = true;
  result = hrHR.components.MuiLocalizationProvider.defaultProps.localeText.hoursClockNumberText("00");
  expected = "00 sati";
};

export const twoHours = () => {
  tested = true;
  result = hrHR.components.MuiLocalizationProvider.defaultProps.localeText.hoursClockNumberText("2");
  expected = "2 sata";
};

export const evening = () => {
  tested = true;
  result = hrHR.components.MuiLocalizationProvider.defaultProps.localeText.hoursClockNumberText("21");
  expected = "21 sat";
};

export const clockUnitAgrees = () => !tested || result === expected;
