import { variance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const laterFirst = () => {
  const t = 1700000000000000;
  tested = true;
  result = String(variance([t + 0.25, t]));
  expected = "0.03125";
};

export const earlierFirst = () => {
  const t = 1700000000000000;
  tested = true;
  result = String(variance([t, t + 0.25]));
  expected = "0.03125";
};

export const relativeTimes = () => {
  tested = true;
  result = String(variance([0.25, 0]));
  expected = "0.03125";
};

export const largeOutlier = () => {
  tested = true;
  result = String(variance([4.644600910557094e154, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]));
  expected = "1.7976931348623157e+308";
};

export const tinySpread = () => {
  const x = 2 ** -486;
  const y = x + 3 * 2 ** -538;
  tested = true;
  result = String(variance([y, x, y]));
  expected = "5e-324";
};

export const threeReadings = () => {
  tested = true;
  result = String(variance([1, 2, 3]));
  expected = "1";
};

export const varianceMatchesSpread = () => !tested || result === expected;
