import bigDecimal from "./module.js";

let tested = false;
let remainder = "";
let small = "";
let didTakeSmallRemainder = false;

export const takeRemainder = () => {
  tested = true;
  remainder = bigDecimal.modulus("999999999", "500000000");
};

export const takeSmallRemainder = () => {
  didTakeSmallRemainder = true;
  small = bigDecimal.modulus("7", "4");
};

export const remainderIsNotNegative = () =>
  (!tested || remainder === "499999999") && (!didTakeSmallRemainder || small === "3");
