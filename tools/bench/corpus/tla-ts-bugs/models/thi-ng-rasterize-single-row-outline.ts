import { drawRect } from "./module.js";
import { intBuffer, GRAY8 } from "@thi.ng/pixel";

let tested = false;
let result = "";
let expected = "";

export const outlineRow = () => {
  tested = true;
  const img = intBuffer(3, 1, GRAY8);
  drawRect(img, 0, 0, 3, 1, (grid, x, y) => grid.getAtUnsafe(x, y) + 1, false);
  result = img.data.join(",");
  expected = "1,1,1";
};

export const fillRow = () => {
  tested = true;
  const img = intBuffer(3, 1, GRAY8);
  drawRect(img, 0, 0, 3, 1, (grid, x, y) => grid.getAtUnsafe(x, y) + 1, true);
  result = img.data.join(",");
  expected = "1,1,1";
};

export const oneVisitPerPixel = () => !tested || result === expected;
