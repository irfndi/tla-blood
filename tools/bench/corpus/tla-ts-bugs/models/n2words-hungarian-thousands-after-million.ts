import { toCardinal } from "./module.js";

const codes = (text: string) => text.split("").map(c => c.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const withMillion = () => {
  tested = true;
  result = codes(toCardinal(1001001));
  expected = codes("egymillió-ezer-egy");
};

export const withoutMillion = () => {
  tested = true;
  result = codes(toCardinal(1001));
  expected = codes("ezeregy");
};

export const groupsMatchTotal = () => !tested || result === expected;
