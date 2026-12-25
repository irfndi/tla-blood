import dayjs from "dayjs";
import advancedFormat from "dayjs/plugin/advancedFormat.js";
import locale from "./module.js";

dayjs.extend(advancedFormat);
dayjs.locale(locale);

const units = (label: string) => {
  let codes = "";
  for (let i = 0; i < label.length; i += 1) {
    if (i > 0) codes += " ";
    codes += String(label.charCodeAt(i));
  }
  return codes;
};

let tested = false;
let result = "";
let expected = "";

export const languageDay = () => {
  tested = true;
  result = units(dayjs(new Date(2024, 1, 21)).locale("bn-bd").format("Do"));
  expected = units("21শে");
};

export const firstDay = () => {
  tested = true;
  result = units(dayjs(new Date(2024, 1, 1)).locale("bn-bd").format("Do"));
  expected = units("1লা");
};

export const suffixFitsDay = () => !tested || result === expected;
