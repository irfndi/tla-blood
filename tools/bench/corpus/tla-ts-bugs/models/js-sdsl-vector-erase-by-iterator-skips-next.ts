import { Deque, Vector } from "./module.js";

let tested = false;
let next = 0;
let dequeTested = false;
let keptPosition = false;
let items = "";
let reverse = "";
let didEraseInReverse = false;

export const eraseByIterator = () => {
  tested = true;
  const vector = new Vector([10, 20, 30, 40]);
  next = vector.eraseElementByIterator(vector.find(20)).pointer;
};

export const eraseFromDeque = () => {
  dequeTested = true;
  const deque = new Deque([10, 20, 30, 40]);
  const result = deque.eraseElementByIterator(deque.find(20));
  keptPosition = result.equals(deque.begin().next());
  items = [...deque].join(",");
};

export const eraseInReverse = () => {
  didEraseInReverse = true;
  const vector = new Vector([10, 20, 30, 40]);
  const deque = new Deque([10, 20, 30, 40]);
  const first = vector.eraseElementByIterator(vector.rBegin().next());
  const second = deque.eraseElementByIterator(deque.rBegin().next());
  reverse = first.pointer + "," + second.pointer;
};

export const returnsNextIterator = () =>
  (!tested || next === 30) &&
  (!dequeTested || (keptPosition && items === "10,30,40")) &&
  (!didEraseInReverse || reverse === "20,20");
