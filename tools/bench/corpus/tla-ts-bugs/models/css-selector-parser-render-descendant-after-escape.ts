import { createParser, render } from "./module.js";

let tested = false;
let compounds = 0;

const countCompoundsAfterRoundTrip = (selector: string) => {
  let rule = createParser()(render(createParser()(selector))).rules[0].nestedRule;
  let count = 1;
  while (rule) {
    count++;
    rule = rule.nestedRule;
  }
  return count;
};

export const checkNonAsciiAncestor = () => {
  tested = true;
  compounds = countCompoundsAfterRoundTrip(".caf" + String.fromCodePoint(0xe9) + " a");
};

export const checkAsciiAncestor = () => {
  tested = true;
  compounds = countCompoundsAfterRoundTrip(".cafe a");
};

export const descendantSurvivesRoundTrip = () => !tested || compounds === 2;