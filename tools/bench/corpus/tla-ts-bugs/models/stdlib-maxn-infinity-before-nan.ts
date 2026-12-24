import fn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const missingLast = () => {
  tested = true;
  result = String(fn(Infinity, 3.14, NaN));
  expected = "NaN";
};

export const missingFirst = () => {
  tested = true;
  result = String(fn(NaN, 3.14, Infinity));
  expected = "NaN";
};

export const complete = () => {
  tested = true;
  result = String(fn(Infinity, 3.14, 4.2));
  expected = "Infinity";
};

export const maximumReflectsMissingData = () => !tested || result === expected;
