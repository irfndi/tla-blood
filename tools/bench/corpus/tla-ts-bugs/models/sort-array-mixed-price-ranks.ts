import sortArray from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const mixedPrices = () => {
  tested = true;
  const rows = sortArray([{price: 5}, {price: undefined}, {price: null}], {by: ["price"], nullRank: -1});
  result = rows.map(row => String(row.price)).join(",");
  expected = "null,5,undefined";
};

export const orderedPrices = () => {
  tested = true;
  const rows = sortArray([{price: null}, {price: 5}, {price: undefined}], {by: ["price"], nullRank: -1});
  result = rows.map(row => String(row.price)).join(",");
  expected = "null,5,undefined";
};

export const priceRanksHold = () => !tested || result === expected;
