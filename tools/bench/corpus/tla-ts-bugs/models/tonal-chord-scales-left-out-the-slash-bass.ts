import { chordScales } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const flatSeventhBass = () => {
  tested = true;
  result = String(chordScales("C/Bb").includes("major"));
  expected = "false";
};

export const thirdBass = () => {
  tested = true;
  result = String(chordScales("C/E").includes("major"));
  expected = "true";
};

export const majorContainsBass = () => !tested || result === expected;
