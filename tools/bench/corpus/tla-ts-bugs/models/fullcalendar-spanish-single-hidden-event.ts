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

export const oneHidden = () => {
  tested = true;
  result = codes(locale.moreLinkHint(1));
  expected = "77,111,115,116,114,97,114,32,49,32,101,118,101,110,116,111,32,109,225,115";
};

export const twoHidden = () => {
  tested = true;
  result = codes(locale.moreLinkHint(2));
  expected = "77,111,115,116,114,97,114,32,50,32,101,118,101,110,116,111,115,32,109,225,115";
};

export const matchesCount = () => !tested || result === expected;
