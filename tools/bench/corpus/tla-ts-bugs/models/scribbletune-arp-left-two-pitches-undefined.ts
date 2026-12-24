import { arp } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const eightNotes = () => {
  tested = true;
  result = arp({ chords: [["C3", "G3"]], count: 8 }).join(" ");
  expected = "C3 G3 C4 G4 C5 G5 C6 G6";
};

export const sixNotes = () => {
  tested = true;
  result = arp({ chords: [["C3", "G3"]], count: 6 }).join(" ");
  expected = "C3 G3 C4 G4 C5 G5";
};

export const octavesComplete = () => !tested || result === expected;
