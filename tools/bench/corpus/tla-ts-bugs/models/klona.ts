import { klona } from "./package/src/index.js";

let notes = "";
let expected = "";

export const copy = (fromFirst: boolean, length: 1 | 2) => {
  const start = fromFirst ? 0 : 1;
  const row = new Uint8Array([60, 64, 67]);
  const selected = new DataView(row.buffer, start, length);
  const clone = klona(selected);
  notes = new Uint8Array(clone.buffer, clone.byteOffset, clone.byteLength).join(",");
  expected = row.slice(start, start + length).join(",");
};

export const copyAll = () => {
  const row = new Uint8Array([60, 64, 67]);
  const clone = klona(new DataView(row.buffer));
  notes = new Uint8Array(clone.buffer, clone.byteOffset, clone.byteLength).join(",");
  expected = "60,64,67";
};

export const keepsSelection = () => notes === expected;
