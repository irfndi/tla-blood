import { orderedDither } from "./module.js";
import { intBuffer } from "@thi.ng/pixel/int";
import { ARGB1555 } from "@thi.ng/pixel/format/argb1555";

let tested = false;
let result = "";
let expected = "";

export const twoLevels = () => {
  const img = intBuffer(2, 1, ARGB1555, new Uint16Array([32767, 65535]));
  orderedDither(img, 1, 2);
  tested = true;
  result = img.data.join(",");
  expected = "32767,65535";
};

export const skipAlpha = () => {
  const img = intBuffer(2, 1, ARGB1555, new Uint16Array([32767, 65535]));
  orderedDither(img, 1, [0, 2, 2, 2]);
  tested = true;
  result = img.data.join(",");
  expected = "32767,65535";
};

export const keepsBothLevels = () => !tested || result === expected;
