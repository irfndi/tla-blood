import increwvariance from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const missingFirst = () => {
  const a = increwvariance(0.5);
  result = String(a(NaN)) + "," + String(a());
  tested = true;
  expected = "NaN,NaN";
};

export const missingSecond = () => {
  const a = increwvariance(0.5);
  a(22);
  result = String(a(NaN)) + "," + String(a());
  tested = true;
  expected = "NaN,NaN";
};

export const missingVariancePersists = () => !tested || result === expected;
