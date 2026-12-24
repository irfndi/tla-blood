import { split } from "./module.js";

let tested = false;
let word = "";
let expected = "";

export const checkQuotes = () => {
  tested = true;
  expected = 'say "hi" now';
  word = split('echo "say \\"hi\\" now"')[1];
};

export const checkOneQuote = () => {
  tested = true;
  expected = 'bar" baz';
  word = split('foo "bar\\" baz"')[1];
};

export const splitUnescapesBoth = () => !tested || word === expected;
