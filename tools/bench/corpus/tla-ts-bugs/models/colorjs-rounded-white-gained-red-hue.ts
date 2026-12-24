import Color from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const roundedWhite = () => {
  tested = true;
  result = String(new Color("white").getAll({ space: "hsl", precision: 3 })[0]);
  expected = "null";
};

export const unroundedWhite = () => {
  tested = true;
  result = String(new Color("white").getAll("hsl")[0]);
  expected = "null";
};

export const whiteHasNoHue = () => !tested || result === expected;
