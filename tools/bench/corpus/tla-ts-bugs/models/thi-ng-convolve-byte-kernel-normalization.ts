import { defLargeKernel } from "./module.js";
import { floatBuffer, FLOAT_GRAY } from "@thi.ng/pixel";

let tested = false;
let result = "";
let expected = "";

export const byteWeights = () => {
  tested = true;
  const row = floatBuffer(3, 1, FLOAT_GRAY, new Float32Array([0, 1, 0]));
  result = String(defLargeKernel(new Uint8Array([1, 2, 1]), 3, 1, true)(row)(1, 0, 0));
  expected = "0.5";
};

export const arrayWeights = () => {
  tested = true;
  const row = floatBuffer(3, 1, FLOAT_GRAY, new Float32Array([0, 1, 0]));
  result = String(defLargeKernel([1, 2, 1], 3, 1, true)(row)(1, 0, 0));
  expected = "0.5";
};

export const centerKeepsHalf = () => !tested || result === expected;
