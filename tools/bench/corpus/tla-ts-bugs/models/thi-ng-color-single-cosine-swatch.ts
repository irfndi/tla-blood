import { cosineGradient, COSINE_GRADIENTS } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const oneSeries = () => {
  tested = true;
  result = String(cosineGradient(1, COSINE_GRADIENTS["red-blue"]).length);
  expected = "1";
};

export const twoSeries = () => {
  tested = true;
  result = String(cosineGradient(2, COSINE_GRADIENTS["red-blue"]).length);
  expected = "2";
};

export const oneSwatchPerSeries = () => !tested || result === expected;
