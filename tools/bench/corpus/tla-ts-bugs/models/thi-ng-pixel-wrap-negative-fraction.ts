import { IntBuffer, GRAY8, defSampler } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const leftCopy = () => {
  tested = true;
  const row = new IntBuffer(2, 1, GRAY8, new Uint8Array([5, 9]));
  result = String(defSampler(row, "nearest", "wrap")(-0.5, 0.5));
  expected = "9";
};

export const originalTile = () => {
  tested = true;
  const row = new IntBuffer(2, 1, GRAY8, new Uint8Array([5, 9]));
  result = String(defSampler(row, "nearest", "wrap")(1.5, 0.5));
  expected = "9";
};

export const tileRepeats = () => !tested || result === expected;
