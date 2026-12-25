import { formatDistanceStrict } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const justUnderMinute = () => {
  tested = true;
  result = formatDistanceStrict(59999, 0);
  expected = "1 minute";
};

export const exactMinute = () => {
  tested = true;
  result = formatDistanceStrict(60000, 0);
  expected = "1 minute";
};

export const roundedMinuteLabel = () => !tested || result === expected;
