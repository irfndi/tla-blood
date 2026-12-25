import intersectionBy from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oppositeSigns = () => {
  tested = true;
  result = JSON.stringify([...intersectionBy(Math.abs, [2], [2, -2, 3])]);
  expected = "[2]";
};

export const sameSign = () => {
  tested = true;
  result = JSON.stringify([...intersectionBy(Math.abs, [2], [2, 2, 3])]);
  expected = "[2]";
};

export const onePerSize = () => !tested || result === expected;
