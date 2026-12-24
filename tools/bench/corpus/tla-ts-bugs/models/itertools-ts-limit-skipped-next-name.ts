import { limit } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const twoNames = () => {
  tested = true;
  const names = ["Ada", "Bo", "Cy"].values();
  const first = Array.from(limit(names, 2));
  result = first.concat(Array.from(names)).join(",");
  expected = "Ada,Bo,Cy";
};

export const allNames = () => {
  tested = true;
  const names = ["Ada", "Bo", "Cy"].values();
  const first = Array.from(limit(names, 3));
  result = first.concat(Array.from(names)).join(",");
  expected = "Ada,Bo,Cy";
};

export const completeRoster = () => !tested || result === expected;
