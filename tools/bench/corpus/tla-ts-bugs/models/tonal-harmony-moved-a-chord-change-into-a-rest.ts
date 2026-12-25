import { analyze } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const quarterRest = () => {
  tested = true;
  const chord = analyze([
    { value: "C3", start: 0, duration: 2 },
    { value: "F3", start: 3, duration: 1 },
  ], { key: "C major", vocabulary: ["major"] }).chords[1];
  result = chord.value + "@" + chord.start.join("/");
  expected = "F@3/1";
};

export const heldNote = () => {
  tested = true;
  const chord = analyze([
    { value: "C3", start: 0, duration: 3 },
    { value: "F3", start: 3, duration: 1 },
  ], { key: "C major", vocabulary: ["major"] }).chords[1];
  result = chord.value + "@" + chord.start.join("/");
  expected = "F@3/1";
};

export const changeAtF = () => !tested || result === expected;
