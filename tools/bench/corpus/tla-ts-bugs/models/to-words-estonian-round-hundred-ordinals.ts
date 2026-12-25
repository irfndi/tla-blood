import { toWords, toOrdinal } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const visitorRank = () => {
  tested = true;
  result = toOrdinal(200);
  expected = "Kahesajas";
};

export const visitorCount = () => {
  tested = true;
  result = toWords(200);
  expected = "Kakssada";
};

export const spellingMatchesUse = () => !tested || result === expected;
