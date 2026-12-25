import { TUI_CHINESE_LANGUAGE_COUNTRIES as names } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const units = (s: string) => s.split("").map(c => c.charCodeAt(0)).join(",");

export const chooseGeorgia = () => {
  tested = true;
  result = units(names.GE);
  expected = units("格鲁吉亚");
};

export const chooseFrenchGuiana = () => {
  tested = true;
  result = units(names.GF);
  expected = units("法属圭亚那");
};

export const chooseGuyana = () => {
  tested = true;
  result = units(names.GY);
  expected = units("圭亚那");
};

export const nameMatchesCountry = () => !tested || result === expected;
