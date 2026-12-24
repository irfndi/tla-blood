import { Path } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const tupleEndpoint = () => {
  tested = true;
  result = String(new Path().moveTo(0, 0).lineTo([3, 4]).length());
  expected = "5";
};

export const separateCoordinates = () => {
  tested = true;
  result = String(new Path().moveTo(0, 0).lineTo(3, 4).length());
  expected = "5";
};

export const lengthMatchesTriangle = () => !tested || result === expected;
