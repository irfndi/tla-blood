import FixedStack from "./package/fixed-stack.js";

let tested = false;
let visited = "";
let visitedFull = "";
let didIterateFull = false;

export const iteratePartlyFilled = () => {
  tested = true;
  const stack = new FixedStack(Array, 3);
  stack.push(7);
  const calls = [];
  stack.forEach((item, index) => {
    calls.push([index, item === undefined ? null : item]);
  });
  visited = JSON.stringify(calls);
};

export const iterateFull = () => {
  didIterateFull = true;
  const stack = new FixedStack(Array, 2);
  stack.push(7);
  stack.push(8);
  const calls = [];
  stack.forEach((item, index) => {
    calls.push([index, item === undefined ? null : item]);
  });
  visitedFull = JSON.stringify(calls);
};

export const forEachMatchesItems = () =>
  (!tested || visited === "[[0,7]]") && (!didIterateFull || visitedFull === "[[0,8],[1,7]]");
