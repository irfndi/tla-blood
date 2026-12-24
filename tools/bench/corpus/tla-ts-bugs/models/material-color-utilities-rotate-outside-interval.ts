import { DynamicScheme, Hct } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const outsideInterval = () => {
  tested = true;
  const red = Hct.fromInt(0xffff0000);
  result = String(DynamicScheme.getRotatedHue(red, [100, 200], [30]));
  expected = String(red.hue);
};

export const emptyTable = () => {
  tested = true;
  const red = Hct.fromInt(0xffff0000);
  result = String(DynamicScheme.getRotatedHue(red, [], []));
  expected = String(red.hue);
};

export const preservesHue = () => !tested || result === expected;
