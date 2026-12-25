import language from "./module.js";

const units = (value: string) => value.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const selectionTemplate = () => {
  tested = true;
  result = units(language.searchPanes.collapse._);
  expected = units("صفحه جستجو (%d)");
};

export const emptySelection = () => {
  tested = true;
  result = units(language.searchPanes.collapse[0]);
  expected = units("صفحه جستجو");
};

export const buttonTemplateMatchesCount = () => !tested || result === expected;
