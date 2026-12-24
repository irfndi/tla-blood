import { createHub } from "./package/hub.js";
import cmyk from "./package/spaces/cmyk.js";
import rgb from "./package/spaces/rgb.js";
import ycbcr from "./package/spaces/ycbcr.js";

let tested = false;
let result = "";
let expected = "";

export const scalarRed = () => {
  tested = true;
  result = String(Math.round(createHub([rgb, cmyk, ycbcr]).cmyk.ycbcr(0, 100, 100, 0, 0.114, 0.299)[0]));
  expected = "81";
};

export const batchRed = () => {
  tested = true;
  result = String(Math.round(createHub([rgb, cmyk, ycbcr]).cmyk.ycbcr([0, 100, 100, 0], 0.114, 0.299)[0]));
  expected = "81";
};

export const usesRedWeight = () => !tested || result === expected;
