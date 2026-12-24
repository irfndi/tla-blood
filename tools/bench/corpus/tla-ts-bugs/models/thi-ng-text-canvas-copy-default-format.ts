import { canvas, clear, getAt, setFormat } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const resetCopy = () => {
  tested = true;
  const c = canvas(3, 1, 5);
  setFormat(c, 2);
  const frame = c.copy();
  clear(frame, true, ".");
  result = String(getAt(frame, 0, 0) >>> 16);
  expected = "5";
};

export const resetOriginal = () => {
  tested = true;
  const c = canvas(3, 1, 5);
  setFormat(c, 2);
  const frame = c;
  clear(frame, true, ".");
  result = String(getAt(frame, 0, 0) >>> 16);
  expected = "5";
};

export const resetRestoresBlue = () => !tested || result === expected;
