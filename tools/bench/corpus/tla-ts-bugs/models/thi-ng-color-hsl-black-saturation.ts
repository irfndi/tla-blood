import { hslHsv } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const black = () => {
  tested = true;
  result = String(hslHsv([], [0, 0, 0, 1]));
  expected = "0,0,0,1";
};

export const red = () => {
  tested = true;
  result = String(hslHsv([], [0, 1, 0.5, 1]));
  expected = "0,1,1,1";
};

export const hsvChannels = () => !tested || result === expected;
