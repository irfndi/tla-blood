import Validator from "./package/src/validator.js";

let tested = false;
let result = "";
let textResult = "";
let didCheckTextDigits = false;

export const checkNumericDigits = () => {
  tested = true;
  try {
    result = String(new Validator({ zip: 12345 }, { zip: "digits:5" }).passes());
  } catch (error) {
    result = error.constructor.name;
  }
};

export const checkTextDigits = () => {
  didCheckTextDigits = true;
  textResult = String(new Validator({ zip: "12345" }, { zip: "digits:5" }).passes());
};

export const validatesNumberDigits = () =>
  (!tested || result === "true") && (!didCheckTextDigits || textResult === "true");
