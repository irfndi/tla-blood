import jexl from "./package/lib/Jexl.js";

let tested = false;
let result = "";

export const checkNegativeSecondElement = () => {
  tested = true;
  try {
    result = jexl.evalSync("[1, -2]").join(",");
  } catch (error) {
    result = String(error);
  }
};

export const checkNegativeFirstElement = () => {
  tested = true;
  try {
    result = jexl.evalSync("[-2, 1]").reverse().join(",");
  } catch (error) {
    result = String(error);
  }
};

export const negativeElementsParse = () => !tested || result === "1,-2";