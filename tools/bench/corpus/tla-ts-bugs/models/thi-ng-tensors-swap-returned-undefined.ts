import { tensor, swap } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const swapSeries = () => {
  const a = tensor([1, 2]);
  const b = tensor([3, 4]);
  tested = true;
  result = String(swap(a, b) === a);
  expected = "true";
};

export const inspectSeries = () => {
  const a = tensor([1, 2]);
  swap(a, tensor([3, 4]));
  tested = true;
  result = a.data.join(",");
  expected = "3,4";
};

export const swapContract = () => !tested || result === expected;
