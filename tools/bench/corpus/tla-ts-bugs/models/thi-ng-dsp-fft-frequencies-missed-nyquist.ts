import { fftFreq } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const defaultBins = () => {
  tested = true;
  result = String(fftFreq(8, 8000));
  expected = "0,1000,2000,3000,4000";
};

export const fiveBins = () => {
  tested = true;
  result = String(fftFreq(8, 8000, 5));
  expected = "0,1000,2000,3000,4000";
};

export const allBinLabels = () => !tested || result === expected;
