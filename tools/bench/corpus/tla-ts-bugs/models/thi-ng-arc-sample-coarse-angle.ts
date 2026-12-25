import { sample } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const coarseAngle = () => {
  tested = true;
  result = String(sample([0,0], [2,2], 0, 0, Math.PI/6, {theta: Math.PI/2})[0]);
  expected = "2,0";
};

export const singleStep = () => {
  tested = true;
  result = String(sample([0,0], [2,2], 0, 0, Math.PI/6, {num: 1})[0]);
  expected = "2,0";
};

export const startsAtRadius = () => !tested || result === expected;
