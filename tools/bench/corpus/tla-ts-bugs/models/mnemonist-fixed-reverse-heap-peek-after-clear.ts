import FixedReverseHeap from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const clearedHeat = () => {
  const heap = new FixedReverseHeap(Array, 3);
  heap.push(34);
  heap.clear();
  tested = true;
  result = String(heap.peek());
  expected = "undefined";
};

export const freshHeat = () => {
  const heap = new FixedReverseHeap(Array, 3);
  tested = true;
  result = String(heap.peek());
  expected = "undefined";
};

export const emptyHasNoTime = () => !tested || result === expected;
