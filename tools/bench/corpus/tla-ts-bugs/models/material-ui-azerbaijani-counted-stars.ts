import { azAZ } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const threeStars = () => {
  tested = true;
  result = azAZ.components.MuiRating.defaultProps.getLabelText(3);
  expected = "3 Ulduz";
};

export const oneStar = () => {
  tested = true;
  result = azAZ.components.MuiRating.defaultProps.getLabelText(1);
  expected = "1 Ulduz";
};

export const fiveStars = () => {
  tested = true;
  result = azAZ.components.MuiRating.defaultProps.getLabelText(5);
  expected = "5 Ulduz";
};

export const countedNounStaysSingular = () => !tested || result === expected;
