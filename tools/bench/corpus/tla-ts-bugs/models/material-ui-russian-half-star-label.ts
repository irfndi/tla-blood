import { ruRU } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const halfStar = () => {
  tested = true;
  result = encodeURIComponent(ruRU.components.MuiRating.defaultProps.getLabelText(0.5));
  expected = encodeURIComponent("0.5 Звезды");
};

export const twoAndHalfStars = () => {
  tested = true;
  result = encodeURIComponent(ruRU.components.MuiRating.defaultProps.getLabelText(2.5));
  expected = encodeURIComponent("2.5 Звезды");
};

export const fiveStars = () => {
  tested = true;
  result = encodeURIComponent(ruRU.components.MuiRating.defaultProps.getLabelText(5));
  expected = encodeURIComponent("5 Звёзд");
};

export const ratingNounAgrees = () => !tested || result === expected;
