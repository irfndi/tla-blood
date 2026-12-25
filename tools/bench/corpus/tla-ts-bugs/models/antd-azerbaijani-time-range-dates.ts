import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const timeRange = () => {
  tested = true;
  result = encodeURIComponent(locale.rangePlaceholder.join(" / "));
  expected = encodeURIComponent("Başlama vaxtı / Bitmə vaxtı");
};

export const singleTime = () => {
  tested = true;
  result = encodeURIComponent(locale.placeholder);
  expected = encodeURIComponent("Vaxtı seç");
};

export const promptsAskForTimes = () => !tested || result === expected;
