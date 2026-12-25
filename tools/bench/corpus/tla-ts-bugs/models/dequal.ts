import { dequal } from "./package/src/index.js";

let isEqual = false;
let hasSameKey = false;

export const compare = (left: 0 | 1, right: 0 | 1) => {
  hasSameKey = left === right;
  isEqual = dequal(new Map([[left, undefined]]), new Map([[right, undefined]]));
};

export const keysAgree = () => isEqual === hasSameKey;