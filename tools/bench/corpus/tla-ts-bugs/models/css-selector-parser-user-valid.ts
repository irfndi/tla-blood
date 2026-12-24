import { createParser } from "./module.js";

let tested = false;
let result = "";

const readSecondItemType = (selector: string) => {
  try {
    return createParser()(selector).rules[0].items[1].type;
  } catch (error) {
    return String(error);
  }
};

export const checkUserValid = () => {
  tested = true;
  result = readSecondItemType("input:user-valid");
};

export const checkUserInvalid = () => {
  tested = true;
  result = readSecondItemType("input:user-invalid");
};

export const userPseudoClassesParse = () => !tested || result === "PseudoClass";