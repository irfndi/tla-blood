import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const almostThreeYears = () => {
  tested = true;
  result = formatDistance("almostXYears", 3).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "103,97,110,100,114,299,122,32,51,32,103,97,100,105";
};

export const overThreeYears = () => {
  tested = true;
  result = formatDistance("overXYears", 3).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "118,97,105,114,257,107,32,110,101,107,257,32,51,32,103,97,100,105";
};

export const anniversarySideMatches = () => !tested || result === expected;
