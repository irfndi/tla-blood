import { localize } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const thirdMinute = () => {
  tested = true;
  result = localize.ordinalNumber(3, { unit: "minute" }).split("").map(c => c.charCodeAt(0)).join(",");
  expected = "51,45,1103";
};

export const thirteenthMinute = () => {
  tested = true;
  result = localize.ordinalNumber(13, { unit: "minute" }).split("").map(c => c.charCodeAt(0)).join(",");
  expected = "49,51,45,1072";
};

export const minuteEndingAgrees = () => !tested || result === expected;
