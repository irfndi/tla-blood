import { slidingWindow } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shrinkWindow = () => {
  tested = true;
  const widths = [3, 1];
  result = JSON.stringify([...slidingWindow({ deref: () => widths.shift() }, false, [4, 7])]);
  expected = "[[7]]";
};

export const singleReading = () => {
  tested = true;
  result = JSON.stringify([...slidingWindow(1, false, [7])]);
  expected = "[[7]]";
};

export const onlyNewest = () => !tested || result === expected;
