import dnanmeanpn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const withMissing = () => {
  tested = true;
  result = String(dnanmeanpn(2, new Float64Array([NaN, Infinity]), 1));
  expected = "Infinity";
};

export const observedOnly = () => {
  tested = true;
  result = String(dnanmeanpn(1, new Float64Array([Infinity]), 1));
  expected = "Infinity";
};

export const sameObservation = () => !tested || result === expected;
