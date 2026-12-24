import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const inOneMonth = () => {
  tested = true;
  result = formatDistance("xMonths", 1, { addSuffix: true, comparison: 1 }).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "963,949,32,49,32,956,942,957,945";
};

export const oneMonth = () => {
  tested = true;
  result = formatDistance("xMonths", 1).split("").map((c) => c.charCodeAt(0)).join(",");
  expected = "49,32,956,942,957,945,962";
};

export const inflectsGreekMonth = () => !tested || result === expected;
