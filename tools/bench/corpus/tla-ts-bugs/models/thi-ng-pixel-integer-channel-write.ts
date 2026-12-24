import { IntBuffer } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const paintRed = () => {
  tested = true;
  const tile = new IntBuffer(1, 1);
  result = String(tile.setChannelAt(0, 0, 3, 125).getChannelAt(0, 0, 3));
  expected = "125";
};

export const keepZero = () => {
  tested = true;
  const tile = new IntBuffer(1, 1);
  result = String(tile.setChannelAt(0, 0, 3, 0).getChannelAt(0, 0, 3));
  expected = "0";
};

export const readBackMatchesWrite = () => !tested || result === expected;
