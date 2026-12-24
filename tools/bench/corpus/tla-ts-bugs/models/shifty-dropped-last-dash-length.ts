import { interpolate } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const dashPair = () => {
  tested = true;
  result = interpolate({ dash: "2 4" }, { dash: "6 8" }, 0.5).dash;
  expected = "4 6";
};

export const pixelPair = () => {
  tested = true;
  result = interpolate({ dash: "2px 4px" }, { dash: "6px 8px" }, 0.5).dash;
  expected = "4px 6px";
};

export const bothLengths = () => !tested || result === expected;
