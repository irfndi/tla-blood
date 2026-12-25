import poker from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const diamondFirst = () => {
  tested = true;
  result = poker.evaluate(["9d", "9h", "8h", "7h", "6h"]).keyCards.isComboDraw.join(" ");
  expected = "9d 9h 8h 7h 6h";
};

export const heartFirst = () => {
  tested = true;
  result = poker.evaluate(["9h", "9d", "8h", "7h", "6h"]).keyCards.isComboDraw.join(" ");
  expected = "9h 8h 7h 6h";
};

export const matchesDrawOrder = () => !tested || result === expected;
