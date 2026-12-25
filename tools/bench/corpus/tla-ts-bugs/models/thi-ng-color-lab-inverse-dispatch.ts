import { invert, labD50, oklab } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const invertLab = () => {
  tested = true;
  try {
    result = String(invert([], labD50(0.25, 0, 0, 0.5))[0]);
  } catch (error) {
    result = error.name;
  }
  expected = "0.75";
};

export const invertOklab = () => {
  tested = true;
  result = String(invert([], oklab(0.25, 0, 0, 0.5))[0]);
  expected = "0.75";
};

export const lightnessInverts = () => !tested || result === expected;
