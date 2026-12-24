import { argb32, multiColorGradientBuffer } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const interleaved = () => {
  tested = true;
  result = String(multiColorGradientBuffer({ num: 3, stops: [[0, argb32(0xff000000)], [1, argb32(0xff0000fe)]] }, new Uint32Array([0, 1, 0, 2, 0, 3]), 0, 1, 2).join(","));
  expected = "4278190080,1,4278190207,2,4278190334,3";
};

export const dense = () => {
  tested = true;
  result = String(multiColorGradientBuffer({ num: 3, stops: [[0, argb32(0xff000000)], [1, argb32(0xff0000fe)]] }, new Uint32Array(3), 0, 1, 1).join(","));
  expected = "4278190080,4278190207,4278190334";
};

export const layoutPreserved = () => !tested || result === expected;
