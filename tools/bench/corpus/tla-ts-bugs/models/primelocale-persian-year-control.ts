import { fa } from "./module.js";
function units(text: string) {
  let value = "";
  for (let index = 0; index < text.length; index++) {
    if (index > 0) value += ",";
    value += String(text.charCodeAt(index));
  }
  return value;
}

let tested = false;
let result = "";
let expected = "";

export const chooseYear = () => {
  tested = true;
  result = units(fa.chooseYear);
  expected = "1575,1606,1578,1582,1575,1576,32,1587,1575,1604";
};

export const chooseDate = () => {
  tested = true;
  result = units(fa.chooseDate);
  expected = "1575,1606,1578,1582,1575,1576,32,1578,1575,1585,1740,1582";
};

export const promptNamesSelection = () => !tested || result === expected;
