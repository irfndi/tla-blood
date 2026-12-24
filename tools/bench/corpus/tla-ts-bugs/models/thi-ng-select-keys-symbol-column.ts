import { selectKeys } from "./module.js";

const qty = Symbol("qty");
let tested = false;
let result = "";
let expected = "";

export const symbolQuantity = () => {
  tested = true;
  result = String([...selectKeys(["id", qty], [{id: 1, [qty]: 7}])][0][qty]);
  expected = "7";
};

export const namedQuantity = () => {
  tested = true;
  result = String([...selectKeys(["id", "qty"], [{id: 1, qty: 7}])][0].qty);
  expected = "7";
};

export const quantitySurvives = () => !tested || result === expected;
