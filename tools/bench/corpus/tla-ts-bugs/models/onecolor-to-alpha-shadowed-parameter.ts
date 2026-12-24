import color from "./package/index.js";

let tested = false;
let result = "";
let expected = "";

export const checkGreyOverBlack = () => {
  tested = true;
  try {
    result = color("#808080").toAlpha(color("#000000")).hexa();
  } catch (error) {
    if (!(error instanceof TypeError)) throw error;
    result = "TypeError";
  }
  expected = "#ffffff80";
};

export const checkBlueOverWhite = () => {
  tested = true;
  const blue = color("#7f7fff").alpha(0.5);
  try {
    result = blue.toAlpha(color("#ffffff")).hexa() + " / " + blue.hexa();
  } catch (error) {
    if (!(error instanceof TypeError)) throw error;
    result = "TypeError";
  }
  expected = "#0000ff40 / #7f7fff80";
};

export const setGreyOpacity = () => {
  tested = true;
  const grey = color("#808080");
  result = grey.alpha(0.5).hexa() + " / " + grey.hexa();
  expected = "#80808080 / #808080ff";
};

export const turnsBlackIntoAlpha = () => !tested || result === expected;
