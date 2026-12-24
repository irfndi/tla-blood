import { analyzeChord } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const melodicSixth = () => {
  tested = true;
  result = analyzeChord("C minor", "G#o7", { next: "Am7b5" })[0].numeral;
  expected = "viio7/vi";
};

export const majorSecond = () => {
  tested = true;
  result = analyzeChord("C major", "C#o7", { next: "Dm7" })[0].numeral;
  expected = "viio7/ii";
};

export const namesTarget = () => !tested || result === expected;
