import { mtsToMtsBytes } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nearA = () => {
  tested = true;
  result = String(mtsToMtsBytes(68.99998));
  expected = "69,0,0";
};

export const oneStepBelow = () => {
  tested = true;
  result = String(mtsToMtsBytes(68.99994));
  expected = "68,127,127";
};

export const nearestTuning = () => !tested || result === expected;
