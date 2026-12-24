import { TUI_HEBREW_LANGUAGE_CORE as he } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const codes = (label: string) => label.split("").map(c => c.charCodeAt(0)).join(",");

export const saturday = () => {
  tested = true;
  result = codes(he.shortWeekDays[5]);
  expected = codes("שבת");
};

export const sunday = () => {
  tested = true;
  result = codes(he.shortWeekDays[6]);
  expected = codes("יום א׳");
};

export const friday = () => {
  tested = true;
  result = codes(he.shortWeekDays[4]);
  expected = codes("שישי");
};

export const labelMatchesDay = () => !tested || result === expected;
