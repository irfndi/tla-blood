import { abs2greg, greg2abs } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const leapDay = () => {
  tested = true;
  result = String(greg2abs(abs2greg(-306)));
  expected = "-306";
};

export const marchFirst = () => {
  tested = true;
  result = String(greg2abs(abs2greg(-305)));
  expected = "-305";
};

export const sameDay = () => !tested || result === expected;
