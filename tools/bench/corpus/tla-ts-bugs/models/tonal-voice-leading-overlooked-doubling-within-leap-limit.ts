import { path } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fourSemitones = () => {
  tested = true;
  result = String(path([[["G#3","C#4","A4","E5"],["C#4","E4","A4","G#5"]]], { previous: ["C4","E4","C5"], maxLeap: 4 }).cost);
  expected = "14";
};

export const eightSemitones = () => {
  tested = true;
  result = String(path([[["G#3","C#4","A4","E5"],["C#4","E4","A4","G#5"]]], { previous: ["C4","E4","C5"], maxLeap: 8 }).cost);
  expected = "12";
};

export const costRespectsLimit = () => !tested || result === expected;
