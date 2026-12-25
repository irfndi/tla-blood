import { Chord, KeySignatureOfC } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const highTriad = () => {
  tested = true;
  result = String(new KeySignatureOfC().getDegree(Chord.for("C6 E6 G6")));
  expected = "tonic";
};

export const lowerTriad = () => {
  tested = true;
  result = String(new KeySignatureOfC().getDegree(Chord.for("C5 E5 G5")));
  expected = "tonic";
};

export const keepsTonic = () => !tested || result === expected;
