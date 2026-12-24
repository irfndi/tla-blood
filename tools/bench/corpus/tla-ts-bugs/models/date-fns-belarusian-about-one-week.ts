import { formatDistance } from "./module.js";

function units(text: string) {
  let out = "";
  for (let i = 0; i < text.length; i++) {
    out += " " + text.charCodeAt(i);
  }
  return out;
}

let tested = false;
let result = "";
let expected = "";

export const aboutOneWeek = () => {
  tested = true;
  result = units(formatDistance("aboutXWeeks", 1));
  expected = units("каля 1 тыдня");
};

export const aboutTwoWeeks = () => {
  tested = true;
  result = units(formatDistance("aboutXWeeks", 2));
  expected = units("каля 2 тыдняў");
};

export const weekFormMatchesCount = () => !tested || result === expected;
