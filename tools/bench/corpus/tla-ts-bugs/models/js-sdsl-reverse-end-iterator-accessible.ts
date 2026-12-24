import { Deque, Vector } from "./module.js";

let tested = false;
let vector = false;
let deque = false;
let beginTested = false;
let begin = false;

export const checkReverseEnd = () => {
  tested = true;
  vector = new Vector([1, 2, 3]).rEnd().isAccessible();
  deque = new Deque([1, 2, 3]).rEnd().isAccessible();
};

export const checkReverseBegin = () => {
  beginTested = true;
  begin = new Vector([1, 2, 3]).rBegin().isAccessible();
};

export const reverseEndIsNotAccessible = () =>
  (!tested || (!vector && !deque)) && (!beginTested || begin);
