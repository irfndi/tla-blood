import { takeWhile } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const scheduledPause = () => {
  tested = true;
  result = JSON.stringify(takeWhile((x, i) => x > 0 || i === 1)([4, 0, 7, 0]));
  expected = "[4,0,7]";
};

export const noPause = () => {
  tested = true;
  result = JSON.stringify(takeWhile(x => x > 0)([4, 0, 7, 0]));
  expected = "[4]";
};

export const prefixMatchesSchedule = () => !tested || result === expected;
