import { formatHex, hsl, xyb } from "./package/src/index.js";

let tested = false;
let result = "";
let expected = "";

export const blackSwatch = () => {
  tested = true;
  result = formatHex(hsl(xyb("black")));
  expected = "#000000";
};

export const whiteSwatch = () => {
  tested = true;
  result = formatHex(hsl(xyb("white")));
  expected = "#ffffff";
};

export const endpointsKeepColor = () => !tested || result === expected;
