import xpath from "./package/xpath.js";

let tested = false;
let length = 0;
let second = "";
let hasSurrogatePair = false;

export const checkStringLength = () => {
  tested = true;
  hasSurrogatePair = true;
  const text = String.fromCodePoint(0x1f600) + "ab";
  length = xpath.parse('string-length("' + text + '")').evaluateNumber();
  second = JSON.stringify(xpath.parse('substring("' + text + '", 2, 1)').evaluateString());
};

export const checkAsciiLength = () => {
  tested = true;
  hasSurrogatePair = false;
  const text = "ab";
  length = xpath.parse('string-length("' + text + '")').evaluateNumber();
  second = JSON.stringify(xpath.parse('substring("' + text + '", 2, 1)').evaluateString());
};

export const countsSurrogatePairOnce = () => !tested || (hasSurrogatePair
  ? length === 3 && second === '"a"'
  : length === 2 && second === '"b"');
