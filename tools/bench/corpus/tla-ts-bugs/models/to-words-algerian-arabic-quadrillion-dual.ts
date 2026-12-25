import { toWords } from "./module.js";

toWords(1);
const codes = (text: string) => text.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const twoQuadrillion = () => {
  tested = true;
  result = codes(toWords(2000000000000000));
  expected = codes("كوادريليونان");
};

export const twoTrillion = () => {
  tested = true;
  result = codes(toWords(2000000000000));
  expected = codes("تريليونان");
};

export const dualMatchesScale = () => !tested || result === expected;
