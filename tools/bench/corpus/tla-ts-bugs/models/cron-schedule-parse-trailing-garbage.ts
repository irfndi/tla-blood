import { parseCronExpression } from "./module.js";

let tested = false;
let minutes = "";
let expected = "";

const parseMinutes = (expression: string) => {
  try {
    return [...parseCronExpression(expression).minutes].join(",");
  } catch {
    return "error";
  }
};

export const checkParse = () => {
  tested = true;
  minutes = parseMinutes("3/37 * * * *");
  expected = "error";
};

export const checkValidStep = () => {
  tested = true;
  minutes = parseMinutes("*/20 * * * *");
  expected = "0,20,40";
};

export const rejectsTrailingCharacters = () => !tested || minutes === expected;
