import { ur } from "./module.js";

function codeUnits(label: string) {
  let text = "";
  for (let i = 0; i < label.length; i++) {
    if (i) text += ",";
    text += String(label.charCodeAt(i));
  }
  return text;
}

let tested = false;
let result = "";
let expected = "";

export const lowerBound = () => {
  tested = true;
  result = codeUnits(ur.gte);
  expected = "1587,1746,32,1576,1681,1575,32,1740,1575,32,1605,1587,1575,1608,1740";
};

export const upperBound = () => {
  tested = true;
  result = codeUnits(ur.lte);
  expected = "1587,1746,32,1705,1605,32,1740,1575,32,1605,1587,1575,1608,1740";
};

export const strictBound = () => {
  tested = true;
  result = codeUnits(ur.gt);
  expected = "1576,1681,1575";
};

export const operatorMatchesBound = () => !tested || result === expected;
