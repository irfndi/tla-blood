import { FloatBuffer } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const rectangle = () => {
  tested = true;
  const tile = new FloatBuffer(2, 3);
  tile.setAt(1, 3 - 1, [1, 0, 0, 1]);
  result = String(tile.rotateCW().getChannelAt(0, 1, 0));
  expected = "1";
};

export const square = () => {
  tested = true;
  const tile = new FloatBuffer(2, 2);
  tile.setAt(1, 2 - 1, [1, 0, 0, 1]);
  result = String(tile.rotateCW().getChannelAt(0, 1, 0));
  expected = "1";
};

export const redMovedLeft = () => !tested || result === expected;
