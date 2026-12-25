import { fr } from "./module.js";

const units = (label: string) => label.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const minutesAgo = () => {
  tested = true;
  result = units(fr["richtexteditor-ui"].commentMinutesAgo);
  expected = units("il y a {0} min");
};

export const hoursAgo = () => {
  tested = true;
  result = units(fr["richtexteditor-ui"].commentHoursAgo);
  expected = units("il y a {0} heures");
};

export const timeUnitMatches = () => !tested || result === expected;
