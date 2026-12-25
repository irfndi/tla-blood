import increwmean from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const largeDrop = () => {
  tested = true;
  const acc = increwmean(1);
  acc(100000000);
  result = String(acc(1e-9));
  expected = "1e-9";
};

export const fromZero = () => {
  tested = true;
  const acc = increwmean(1);
  acc(0);
  result = String(acc(1e-9));
  expected = "1e-9";
};

export const latestReading = () => !tested || result === expected;
