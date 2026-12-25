import titleize from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const deseretCard = () => {
  tested = true;
  result = String(titleize("letter 𐐨").codePointAt(7));
  expected = "66560";
};

export const latinCard = () => {
  tested = true;
  result = String(titleize("letter a").codePointAt(7));
  expected = "65";
};

export const capitalizeCardLetter = () => !tested || result === expected;
