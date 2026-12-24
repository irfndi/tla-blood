import { rotateZS3 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const sharedArray = () => {
  tested = true;
  const v = [1, 0, 5, 0, 0, 0];
  const rotated = rotateZS3(v, v, Math.PI / 2, 3, 0);
  result = [Math.round(rotated[3]), Math.round(rotated[4]), rotated[5]].join(",");
  expected = "0,1,5";
};

export const separateArrays = () => {
  tested = true;
  const v = [1, 0, 5, 0, 0, 0];
  const rotated = rotateZS3([1, 0, 5, 0, 0, 0], v, Math.PI / 2, 3, 0);
  result = [Math.round(rotated[3]), Math.round(rotated[4]), rotated[5]].join(",");
  expected = "0,1,5";
};

export const vertexPreserved = () => !tested || result === expected;
