import { step, comp, take, takeLast } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const penultimate = () => {
  tested = true;
  const f = step(comp(take(3), takeLast(2), take(1)));
  f(4);
  f(7);
  result = String(f(8));
  expected = "7";
};

export const last = () => {
  tested = true;
  const f = step(comp(take(3), takeLast(1), take(2)));
  f(4);
  f(7);
  result = String(f(8));
  expected = "8";
};

export const readingMatchesTail = () => !tested || result === expected;
