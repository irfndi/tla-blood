import { getMidiForNoteName } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const cFlat = () => {
  tested = true;
  result = String(getMidiForNoteName("C♭", 4));
  expected = "59";
};

export const middleC = () => {
  tested = true;
  result = String(getMidiForNoteName("C", 4));
  expected = "60";
};

export const matchesWrittenPitch = () => !tested || result === expected;
