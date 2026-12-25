import { deinterleave2, interleave2 } from "./module.js";

let tested = false;
let decoded = 0;
let encoded = 0;

export const decodeValueAbove255 = () => {
  tested = true;
  encoded = 300;
  decoded = deinterleave2(interleave2(300, 5), 0);
};

export const decodeValueBelow256 = () => {
  tested = true;
  encoded = 200;
  decoded = deinterleave2(interleave2(200, 5), 0);
};

export const decodeReturnsEncodedValue = () => !tested || decoded === encoded;
