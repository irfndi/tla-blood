import humanizeDuration from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const extraHalfSecond = () => {
  tested = true;
  result = humanizeDuration(60500, { maxDecimalPoints: 0 });
  expected = "1 minute";
};

export const exactMinute = () => {
  tested = true;
  result = humanizeDuration(60000, { maxDecimalPoints: 0 });
  expected = "1 minute";
};

export const omitZeroSeconds = () => !tested || result === expected;
