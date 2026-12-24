import { format } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const wideWord = () => {
  tested = true;
  result = format(-1, { notation: "hex", wordSize: 64 });
  expected = "0xffffffffffffffffi64";
};

export const byteWord = () => {
  tested = true;
  result = format(-1, { notation: "hex", wordSize: 8 });
  expected = "0xffi8";
};

export const allBitsSet = () => !tested || result === expected;
