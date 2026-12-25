import { fillPoly } from "./module.js";
import { intBuffer } from "@thi.ng/pixel/int";
import { GRAY8 } from "@thi.ng/pixel/format/gray8";

let tested = false;
let result = "";
let expected = "";

export const notched = () => {
  const img = intBuffer(5, 4, GRAY8);
  fillPoly(img, [[0,0],[1,0],[2,2],[3,0],[4,0],[4,3],[0,3]], (g, x, y) => g.getAtUnsafe(x, y) + 1);
  tested = true;
  result = img.data.slice(10, 15).join(",");
  expected = "1,1,1,1,1";
};

export const rectangle = () => {
  const img = intBuffer(5, 4, GRAY8);
  fillPoly(img, [[0,0],[4,0],[4,3],[0,3]], (g, x, y) => g.getAtUnsafe(x, y) + 1);
  tested = true;
  result = img.data.slice(10, 15).join(",");
  expected = "1,1,1,1,1";
};

export const oneVisit = () => !tested || result === expected;
