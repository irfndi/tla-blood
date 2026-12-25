import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const deliveryDays = () => {
  tested = true;
  result = formatDistance("xDays", 3).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "51,32,1603,1736,1606";
};

export const singleDay = () => {
  tested = true;
  result = formatDistance("xDays", 1).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1576,1609,1585,32,1603,1736,1606";
};

export const dayCountPrecedesUnit = () => !tested || result === expected;
