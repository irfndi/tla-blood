import colorString from "./package/index.js";

let tested = false;
let generated = "";
let parsed = "";
let expectedGenerated = "";
let expectedParsed = "";

export const checkExponentAlpha = () => {
  tested = true;
  generated = colorString.to.rgb(136, 191, 77, 7.5e-7);
  parsed = JSON.stringify(colorString.get.rgb(generated));
  expectedGenerated = "rgba(136, 191, 77, 7.5e-7)";
  expectedParsed = "[136,191,77,7.5e-7]";
};

export const checkDecimalAlpha = () => {
  tested = true;
  generated = colorString.to.rgb(136, 191, 77, 0.000001);
  parsed = JSON.stringify(colorString.get.rgb(generated));
  expectedGenerated = "rgba(136, 191, 77, 0.000001)";
  expectedParsed = "[136,191,77,0.000001]";
};

export const readsGeneratedRgb = () => !tested || (generated === expectedGenerated && parsed === expectedParsed);
