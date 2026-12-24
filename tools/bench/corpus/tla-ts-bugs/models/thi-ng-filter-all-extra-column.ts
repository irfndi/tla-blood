import { filterAll } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const positiveQuantity = () => {
  tested = true;
  result = JSON.stringify(filterAll((x: number) => x > 0, [1, 0, 2], [5, 8, 9]));
  expected = "[[1,2],[5,9]]";
};

export const soldOut = () => {
  tested = true;
  result = JSON.stringify(filterAll((x: number) => x > 0, [0, 0], [5, 8]));
  expected = "[[],[]]";
};

export const orderTotal = () => {
  tested = true;
  const [quantities, prices, items] = filterAll(
    (x: number) => x > 0,
    [2, 0, 3],
    [5, 8, 9],
    ["A", "B", "C"]
  );
  let total = 0;
  for (let i = 0; i < quantities.length; i++) {
    total += quantities[i] * prices[i];
  }
  result = JSON.stringify([quantities, prices, items, total]);
  expected = '[[2,3],[5,9],["A","C"],37]';
};

export const columnsMatch = () => !tested || result === expected;
