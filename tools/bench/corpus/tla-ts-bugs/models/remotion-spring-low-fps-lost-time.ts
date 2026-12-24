import { spring } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const tenFps = () => {
  tested = true;
  result = String(Math.round(100 * spring({fps: 10, frame: 1})));
  expected = "34";
};

export const thirtyFps = () => {
  tested = true;
  result = String(Math.round(100 * spring({fps: 30, frame: 3})));
  expected = "34";
};

export const samePosition = () => !tested || result === expected;
