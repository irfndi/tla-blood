import { canvas, textBox, formatCanvas } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const paddedBox = () => {
  tested = true;
  const box = canvas(6, 5);
  textBox(box, 0, 0, 6, 5, "One\nTwo\nTri", { padding: [0, 1] });
  result = formatCanvas(box).split("\n")[4];
  expected = "+----+";
};

export const plainBox = () => {
  tested = true;
  const box = canvas(6, 5);
  textBox(box, 0, 0, 6, 5, "One\nTwo\nTri", { padding: [0, 0] });
  result = formatCanvas(box).split("\n")[4];
  expected = "+----+";
};

export const bottomFrameIntact = () => !tested || result === expected;
