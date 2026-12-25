import { parse, chords, chordAt } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const repeatHeldBar = () => {
  tested = true;
  result = chordAt(chords(parse("| Dm7 G7 | | % |")), 8).value;
  expected = "G7";
};

export const repeatChanges = () => {
  tested = true;
  result = chordAt(chords(parse("| Dm7 G7 | % |")), 4).value;
  expected = "Dm7";
};

export const repeatMatchesPreviousBar = () => !tested || result === expected;
