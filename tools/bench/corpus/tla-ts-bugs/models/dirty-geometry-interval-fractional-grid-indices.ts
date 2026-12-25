import { Interval2 } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const ascending = () => {
  tested = true;
  result = [...new Interval2(0.5, 2.5).countUp()].join(",");
  expected = "1,2";
};

export const descending = () => {
  tested = true;
  result = [...new Interval2(0.5, 2.5).countDown()].join(",");
  expected = "2,1";
};

export const aligned = () => {
  tested = true;
  result = [...new Interval2(2, 5).countUp()].join(",");
  expected = "2,3,4,5";
};

export const integerIndices = () => !tested || result === expected;
