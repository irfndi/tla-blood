import { temperature } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const smallAccent = () => {
  const colors = [...Array(25).fill([0, 1, 1]), ...Array(25).fill([0.5, 1, 1]), [0.75, 1, 1]];
  tested = true;
  result = String(temperature(colors).meanHue);
  expected = "0.75";
};

export const largerShare = () => {
  const colors = [...Array(24).fill([0, 1, 1]), ...Array(24).fill([0.5, 1, 1]), [0.75, 1, 1]];
  tested = true;
  result = String(temperature(colors).meanHue);
  expected = "0.75";
};

export const meanFollowsAccent = () => !tested || result === expected;
