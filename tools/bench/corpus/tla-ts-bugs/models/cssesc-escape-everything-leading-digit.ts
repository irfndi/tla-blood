import cssesc from "./package/cssesc.js";

let expected = "";
let text = "";

export const checkLeadingDigit = () => {
  expected = "\\31";
  text = cssesc("1", { isIdentifier: true, escapeEverything: true });
};

export const checkLeadingLetter = () => {
  expected = "\\61";
  text = cssesc("a", { isIdentifier: true, escapeEverything: true });
};

export const escapesDigitOnce = () => text === expected;
