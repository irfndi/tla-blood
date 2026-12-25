import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const read_dateSelect = () => {
  tested = true;
  result = encodeURIComponent(locale.dateSelect);
  expected = encodeURIComponent("Sélectionner la date");
};

export const read_timeSelect = () => {
  tested = true;
  result = encodeURIComponent(locale.timeSelect);
  expected = encodeURIComponent("Sélectionner l'heure");
};

export const promptNamesSelection = () => !tested || result === expected;
