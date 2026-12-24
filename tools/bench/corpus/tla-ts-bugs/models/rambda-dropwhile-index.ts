import { dropWhile } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const skipByIndex = () => {
  tested = true;
  result = JSON.stringify(dropWhile((x, i) => i < 1)([4, 7]));
  expected = "[7]";
};

export const skipByValue = () => {
  tested = true;
  result = JSON.stringify(dropWhile(x => x === 4)([4, 7]));
  expected = "[7]";
};

export const onlyWeightRemains = () => !tested || result === expected;
