import { from } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const defaultIndex = () => {
  tested = true;
  result = from(["Ada", "Bo", "Cy"]).takeWhile((_name, i = 0) => i < 2).toArray().join(",");
  expected = "Ada,Bo";
};

export const requiredIndex = () => {
  tested = true;
  result = from(["Ada", "Bo", "Cy"]).takeWhile((_name, i) => i < 2).toArray().join(",");
  expected = "Ada,Bo";
};

export const previewFits = () => !tested || result === expected;
