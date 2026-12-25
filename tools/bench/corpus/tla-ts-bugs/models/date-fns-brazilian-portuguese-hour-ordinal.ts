import { localize } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const eleventhHour = () => {
  tested = true;
  result = localize.ordinalNumber(11, { unit: "hour" }).split("").map(c => c.charCodeAt(0)).join(",");
  expected = "49,49,170";
};

export const eleventhMinute = () => {
  tested = true;
  result = localize.ordinalNumber(11, { unit: "minute" }).split("").map(c => c.charCodeAt(0)).join(",");
  expected = "49,49,186";
};

export const endingMatchesUnit = () => !tested || result === expected;
