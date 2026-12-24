import FixedStack from "./package/fixed-stack.js";
import FixedDeque from "./package/fixed-deque.js";
import CircularBuffer from "./package/circular-buffer.js";

let tested = false;
let stack = "";
let deque = "";
let buffer = "";
let fromArray = "";
let didBuildFromArray = false;

export const buildFromSet = () => {
  tested = true;
  try {
    stack = JSON.stringify(Array.from(FixedStack.from(new Set([1, 2, 3]), Array).toArray()));
  } catch (error) {
    stack = String(error.message);
  }
  try {
    deque = JSON.stringify(Array.from(FixedDeque.from(new Set([1, 2, 3]), Array).toArray()));
  } catch (error) {
    deque = String(error.message);
  }
  try {
    buffer = JSON.stringify(Array.from(CircularBuffer.from(new Set([1, 2, 3]), Array).toArray()));
  } catch (error) {
    buffer = String(error.message);
  }
};

export const buildFromArray = () => {
  didBuildFromArray = true;
  fromArray = JSON.stringify(Array.from(FixedStack.from([1, 2, 3], Array).toArray()));
};

export const acceptsAnyIterable = () =>
  (!tested || (stack === "[3,2,1]" && deque === "[1,2,3]" && buffer === "[1,2,3]")) &&
  (!didBuildFromArray || fromArray === "[3,2,1]");
