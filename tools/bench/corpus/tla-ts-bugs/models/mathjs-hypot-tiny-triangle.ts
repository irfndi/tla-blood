import { createHypot } from "./module.js";
import { createTyped } from "./package/src/core/function/typed.js";
import { DEFAULT_CONFIG as config } from "./package/src/core/config.js";
import { createSmallerNumber } from "./package/src/function/relational/smaller.js";
import { createIsPositive } from "./package/src/function/utils/isPositive.js";
import { absNumber, addNumber, divideNumber, multiplyNumber, sqrtNumber } from "./package/src/plain/number/arithmetic.js";

const typed = createTyped({});
const hypot = createHypot({
  typed,
  abs: absNumber,
  addScalar: addNumber,
  divideScalar: divideNumber,
  multiplyScalar: multiplyNumber,
  sqrt: sqrtNumber,
  smaller: createSmallerNumber({ typed, config }),
  isPositive: createIsPositive({ typed, config })
});

let tested = false;
let result = "";
let expected = "";

export const smallTriangle = () => {
  tested = true;
  result = String(hypot(3e-16, 4e-16));
  expected = "5e-16";
};

export const ordinaryTriangle = () => {
  tested = true;
  result = String(hypot(3, 4));
  expected = "5";
};

export const sameProportions = () => !tested || result === expected;
