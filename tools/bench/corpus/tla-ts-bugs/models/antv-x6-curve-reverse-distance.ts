import { Curve } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fromEnd = () => {
  tested = true;
  result = String(new Curve([0, 0], [4, 0], [52, 0], [96, 0]).pointAtLength(-63).x);
  expected = "33";
};

export const fromStart = () => {
  tested = true;
  result = String(new Curve([0, 0], [4, 0], [52, 0], [96, 0]).pointAtLength(33).x);
  expected = "33";
};

export const sameMarker = () => !tested || result === expected;
