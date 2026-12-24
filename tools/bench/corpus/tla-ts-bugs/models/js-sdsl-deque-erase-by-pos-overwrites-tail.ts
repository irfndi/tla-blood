import { Deque } from "./module.js";

let tested = false;
let items = "";
let afterLast = "";
let didEraseLast = false;

export const eraseMiddle = () => {
  tested = true;
  const deque = new Deque([10, 20, 30, 40]);
  deque.eraseElementByPos(1);
  items = [...deque].join(",");
};

export const eraseLast = () => {
  didEraseLast = true;
  const deque = new Deque([10, 20, 30, 40]);
  deque.eraseElementByPos(3);
  afterLast = [...deque].join(",");
};

export const erasesOnlyThatPosition = () =>
  (!tested || items === "10,30,40") && (!didEraseLast || afterLast === "10,20,30");
