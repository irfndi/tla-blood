import { convolve1d } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const nearEdge = () => {
  tested = true;
  result = JSON.stringify([...convolve1d({ src: [1,2,3,4,5], width: 5, weights: [1,1,1,1,1], kwidth: 5 }, [1])]);
  expected = "[15]";
};

export const atCenter = () => {
  tested = true;
  result = JSON.stringify([...convolve1d({ src: [1,2,3,4,5], width: 5, weights: [1,1,1,1,1], kwidth: 5 }, [2])]);
  expected = "[15]";
};

export const ringSum = () => !tested || result === expected;
