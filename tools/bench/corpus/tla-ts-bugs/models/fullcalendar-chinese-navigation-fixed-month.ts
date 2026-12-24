import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

function codes(text: string) {
  let output = "";
  for (let i = 0; i < text.length; i++) {
    output += (i === 0 ? "" : ",") + String(text.charCodeAt(i));
  }
  return output;
}

export const nextButton = () => {
  tested = true;
  result = codes(locale.nextText);
  expected = "19979,19968,20010";
};

export const previousButton = () => {
  tested = true;
  result = codes(locale.prevText);
  expected = "19978,19968,20010";
};

export const monthUnit = () => {
  tested = true;
  result = codes(locale.monthText);
  expected = "26376";
};

export const matchesButton = () => !tested || result === expected;
