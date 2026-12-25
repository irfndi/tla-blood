import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const elapsedSeconds = () => {
  tested = true;
  result = formatDistance("xSeconds", 2).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "50,32,3128,3142,3093,3112,3149,3122,3137";
};

export const secondsAgo = () => {
  tested = true;
  result = formatDistance("xSeconds", 2, { addSuffix: true, comparison: -1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "50,32,3128,3142,3093,3112,3149,3122,32,3093,3149,3120,3135,3108,3074";
};

export const secondsMatchContext = () => !tested || result === expected;
