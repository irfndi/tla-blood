import { Cam16 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const blackFromCoordinates = () => {
  tested = true;
  result = String(Cam16.fromJch(0, 0, 0).s);
  expected = "0";
};

export const blackFromArgb = () => {
  tested = true;
  result = String(Cam16.fromInt(0xff000000).s);
  expected = "0";
};

export const blackHasZeroSaturation = () => !tested || result === expected;
