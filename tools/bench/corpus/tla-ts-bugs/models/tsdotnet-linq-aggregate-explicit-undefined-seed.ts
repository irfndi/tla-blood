import aggregate from "./module.js";

let tested = false;
let result = "";
let expected = "";

function total(seed) {
  const sum = aggregate((n, text) => (n ?? 0) + Number(text), seed)(["4", "6"]);
  return typeof sum + " " + String(sum);
}

export const firstBatch = () => {
  tested = true;
  result = total(undefined);
  expected = "number 10";
};

export const zeroSubtotal = () => {
  tested = true;
  result = total(0);
  expected = "number 10";
};

export const numericTotal = () => !tested || result === expected;
