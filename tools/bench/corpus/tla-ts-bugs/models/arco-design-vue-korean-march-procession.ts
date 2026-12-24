import ko from "./module.js";

const units = (label: string) => label.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const marchHeading = () => {
  tested = true;
  result = units(ko.calendar.month.long.March);
  expected = units("삼월");
};

export const marchPicker = () => {
  tested = true;
  result = units(ko.datePicker.month.short.March);
  expected = units("삼월");
};

export const aprilHeading = () => {
  tested = true;
  result = units(ko.calendar.month.long.April);
  expected = units("사월");
};

export const monthNameMatches = () => !tested || result === expected;
