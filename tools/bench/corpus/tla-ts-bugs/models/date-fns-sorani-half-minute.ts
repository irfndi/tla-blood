import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const halfMinute = () => {
  tested = true;
  result = formatDistance("halfAMinute", 0).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "1606,1740,1608,32,1582,1608,1604,1749,1705";
};

export const oneMinute = () => {
  tested = true;
  result = formatDistance("xMinutes", 1).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "49,32,1582,1608,1604,1749,1705";
};

export const minuteUnit = () => !tested || result === expected;
