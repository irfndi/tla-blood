import plur from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoComputers = () => {
  tested = true;
  result = plur("IIe", 2);
  expected = "IIes";
};

export const twoPies = () => {
  tested = true;
  result = plur("pie", 2);
  expected = "pies";
};

export const keepsOriginalLetters = () => !tested || result === expected;
