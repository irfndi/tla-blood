import { intBuffer } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const startWipe = () => {
  const src = intBuffer(1, 1);
  const dest = intBuffer(1, 1);
  src.data[0] = 0xff0000ff;
  src.blend(x => x, dest, { w: 0 });
  tested = true;
  result = String(dest.data[0]);
  expected = "0";
};

export const finishWipe = () => {
  const src = intBuffer(1, 1);
  const dest = intBuffer(1, 1);
  src.data[0] = 0xff0000ff;
  src.blend(x => x, dest, { w: 1 });
  tested = true;
  result = String(dest.data[0]);
  expected = "4278190335";
};

export const matchesVisibleColumns = () => !tested || result === expected;
