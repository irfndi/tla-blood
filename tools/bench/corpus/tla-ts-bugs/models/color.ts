import Color from "./module.js";

let tested = false;
let opacity = -1;
let expected = 100;

export const convert = (percent: 50 | 75 | 100) => {
  const blue = Color.rgb(20, 80, 140, percent / 100);
  opacity = blue.grayscale().alpha() * 100;
  expected = percent;
  tested = true;
};

export const keepsOpacity = () => !tested || opacity === expected;