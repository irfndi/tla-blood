import chroma from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const halfGreen = () => {
  tested = true;
  result = String(chroma.gl(1, 0.5, 0).set("rgb.r", 0).rgb(false)[1]);
  expected = "127.5";
};

export const integerGreen = () => {
  tested = true;
  result = String(chroma.rgb(255, 128, 0).set("rgb.r", 0).rgb(false)[1]);
  expected = "128";
};

export const greenIsUnchanged = () => !tested || result === expected;
