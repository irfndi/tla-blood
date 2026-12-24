import LinkedList from "./package/linked-list.js";

let tested = false;
let size = -1;
let first = "";
let last = "";
let lastOfTwo = "";
let didShiftOneOfTwo = false;

export const emptyByShift = () => {
  tested = true;
  const list = new LinkedList();
  list.push("a");
  list.shift();
  size = list.size;
  first = list.first() === undefined ? "none" : list.first();
  last = list.last() === undefined ? "none" : list.last();
};

export const shiftOneOfTwo = () => {
  didShiftOneOfTwo = true;
  const list = new LinkedList();
  list.push("a");
  list.push("b");
  list.shift();
  lastOfTwo = list.last();
};

export const emptyListHasNoLast = () =>
  (!tested || (size === 0 && first === "none" && last === "none")) &&
  (!didShiftOneOfTwo || lastOfTwo === "b");
