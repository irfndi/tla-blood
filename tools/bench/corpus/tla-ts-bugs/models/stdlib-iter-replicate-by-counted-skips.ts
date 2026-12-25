import iterReplicateBy from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const skipZero = () => {
  const it = iterReplicateBy([0, 7, 9].values(), (x, i, n) => x > 0 && n < 2 ? 1 : 0);
  tested = true;
  result = Array.from(it).join(",");
  expected = "7,9";
};

export const positiveOnly = () => {
  const it = iterReplicateBy([7, 9].values(), (x, i, n) => x > 0 && n < 2 ? 1 : 0);
  tested = true;
  result = Array.from(it).join(",");
  expected = "7,9";
};

export const keepsBoth = () => !tested || result === expected;
