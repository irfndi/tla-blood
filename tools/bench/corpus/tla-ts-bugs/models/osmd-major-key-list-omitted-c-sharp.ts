import { KeyInstruction } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sevenSharps = () => {
  tested = true;
  result = String(KeyInstruction.getAllPossibleMajorKeyInstructions().some(k => k.Key === 7 && k.willAlterateNote(11)));
  expected = "true";
};

export const sevenFlats = () => {
  tested = true;
  result = String(KeyInstruction.getAllPossibleMajorKeyInstructions().some(k => k.Key === -7 && k.willAlterateNote(5)));
  expected = "true";
};

export const signatureIncludesLastAlteration = () => !tested || result === expected;
