import { FastColor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const readThenEdit = () => {
  tested = true;
  const blue = new FastColor({ r: 0, g: 0, b: 255 });
  blue.getHue();
  result = String(blue.setR(255).getHue());
  expected = "300";
};

export const editDirectly = () => {
  tested = true;
  const blue = new FastColor({ r: 0, g: 0, b: 255 });
  result = String(blue.setR(255).getHue());
  expected = "300";
};

export const magentaHue = () => !tested || result === expected;
