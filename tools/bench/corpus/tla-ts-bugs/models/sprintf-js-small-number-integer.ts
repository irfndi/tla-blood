import sprintfJs from "./package/src/sprintf.js";

let text = "";
let expected = "";

export const checkSmallNumber = () => {
  text = sprintfJs.sprintf("%d", 0.0000001);
  expected = "0";
};

export const checkFraction = () => {
  text = sprintfJs.sprintf("%d", 3.7);
  expected = "3";
};

export const truncatesToInteger = () => text === expected;
