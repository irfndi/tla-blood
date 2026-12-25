import asciichart from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const quarter = () => {
  tested = true;
  result = asciichart.plot([0.25, 0.25]).trim().split(" ")[0];
  expected = "0.25";
};

export const whole = () => {
  tested = true;
  result = asciichart.plot([1, 1]).trim().split(" ")[0];
  expected = "1.00";
};

export const labelMatchesReading = () => !tested || result === expected;
