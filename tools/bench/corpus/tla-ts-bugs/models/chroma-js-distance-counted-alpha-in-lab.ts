import chroma from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const overlayFirst = () => {
  tested = true;
  result = String(chroma.distance(chroma("red").alpha(0.25), "red"));
  expected = "0";
};

export const solidFirst = () => {
  tested = true;
  result = String(chroma.distance("red", chroma("red").alpha(0.25)));
  expected = "0";
};

export const sameLabColor = () => !tested || result === expected;
