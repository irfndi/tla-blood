import { DHeap } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const cancelTask = () => {
  const heap = new DHeap([7]);
  heap.remove(7);
  tested = true;
  result = String(heap.length);
  expected = "0";
};

export const runTask = () => {
  const heap = new DHeap([7]);
  heap.pop();
  tested = true;
  result = String(heap.length);
  expected = "0";
};

export const queueIsEmpty = () => !tested || result === expected;
