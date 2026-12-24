import Color from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const editNamedSwatch = () => {
  const swatch = Color.parse("red");
  swatch.coords[1] = 1;
  tested = true;
  result = new Color("red").coords.join(",");
  expected = "1,0,0";
  swatch.coords[1] = 0;
};

export const editHexSwatch = () => {
  const swatch = Color.parse("#00f");
  swatch.coords[1] = 1;
  tested = true;
  result = new Color("#00f").coords.join(",");
  expected = "0,0,1";
  swatch.coords[1] = 0;
};

export const freshSwatchesKeepColor = () => !tested || result === expected;
