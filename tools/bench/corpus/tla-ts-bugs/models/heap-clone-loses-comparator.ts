import Heap from "./package/lib/heap.js";

let popped = 0;
let expected = 0;

const createHeap = () => {
  const heap = new Heap((left: number, right: number) => right - left);
  heap.push(1);
  heap.push(2);
  heap.push(3);
  return heap;
};

export const check = () => {
  const clone = createHeap().clone();
  clone.push(4);
  popped = clone.pop();
  expected = 4;
};

export const checkOriginal = () => {
  const heap = createHeap();
  heap.push(4);
  popped = heap.pop();
  expected = 4;
};

export const holds = () => popped === expected;
