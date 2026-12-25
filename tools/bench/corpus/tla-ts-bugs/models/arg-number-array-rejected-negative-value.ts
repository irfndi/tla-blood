import arg from "./package/index.js";

let tested = false;
let result = "";
let expected = "";

export const checkNegative = () => {
  tested = true;
  expected = "3,-5";
  try {
    result = arg({ "--offset": [Number] }, { argv: ["--offset", "3", "--offset", "-5"] })["--offset"].join(",");
  } catch (error) {
    result = String(error.code);
  }
};

export const inlineNegative = () => {
  tested = true;
  result = arg({ "--offset": [Number] }, { argv: ["--offset", "3", "--offset=-7"] })["--offset"].join(",");
  expected = "3,-7";
};

export const arrayAcceptsNegative = () => !tested || result === expected;
