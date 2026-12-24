import fn from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneExtraByte = () => {
  tested = true;
  result = String(fn(562949953421313));
  expected = "1125899906842624";
};

export const exactFit = () => {
  tested = true;
  result = String(fn(562949953421312));
  expected = "562949953421312";
};

export const capacityRoundsUp = () => !tested || result === expected;
