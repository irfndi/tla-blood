import { interpolate } from "./package/compiled/interpolate.js";
import { Easing } from "./package/compiled/easing.js";

let tested = false;
let result = "";
let expected = "";

export const withTail = () => {
  tested = true;
  result = String(interpolate(12, [0, 10, 11], [0, 100, 11], {easing: [Easing.spring({allowTail: true, damping: 20, durationRestThreshold: 0.1}), Easing.linear], extrapolateRight: "identity"}));
  expected = "12";
};

export const withoutTail = () => {
  tested = true;
  result = String(interpolate(12, [0, 10, 11], [0, 100, 11], {easing: [Easing.spring({allowTail: false, damping: 20, durationRestThreshold: 0.1}), Easing.linear], extrapolateRight: "identity"}));
  expected = "12";
};

export const identityFrame = () => !tested || result === expected;
