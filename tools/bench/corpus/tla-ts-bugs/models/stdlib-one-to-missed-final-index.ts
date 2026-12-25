import oneTo from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const justAboveOne = () => {
  tested = true;
  result = JSON.stringify(oneTo(1.0000000000000002));
  expected = "[1,2]";
};

export const oneAndAHalf = () => {
  tested = true;
  result = JSON.stringify(oneTo(1.5));
  expected = "[1,2]";
};

export const coversBothIntervals = () => !tested || result === expected;
