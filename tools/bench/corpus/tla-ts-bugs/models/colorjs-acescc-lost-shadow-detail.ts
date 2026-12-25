import Color from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const shadowPixel = () => {
  tested = true;
  result = String(new Color("acescg", [1 / 65536, 0, 0]).to("acescc").to("acescg").coords[0]);
  expected = "0.0000152587890625";
};

export const transitionPixel = () => {
  tested = true;
  result = String(new Color("acescg", [1 / 32768, 0, 0]).to("acescc").to("acescg").coords[0]);
  expected = "0.000030517578125";
};

export const linearRedReturns = () => !tested || result === expected;
