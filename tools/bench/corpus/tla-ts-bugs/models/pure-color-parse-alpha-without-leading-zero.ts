import parse from "./package/parse/index.js";

let tested = false;
let wanted = 0;
let alphaPercent = 0;

export const parseAlphaWithoutLeadingZero = () => {
  tested = true;
  wanted = 50;
  alphaPercent = Math.round(parse("rgba(255, 0, 0, .5)")[3] * 100);
};

export const parseAlphaWithLeadingZero = () => {
  tested = true;
  wanted = 50;
  alphaPercent = Math.round(parse("rgba(255, 0, 0, 0.5)")[3] * 100);
};

export const readsAlpha = () => !tested || alphaPercent === wanted;