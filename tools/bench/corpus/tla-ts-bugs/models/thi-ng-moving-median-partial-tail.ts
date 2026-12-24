import { movingMedian } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const reducedWindow = () => {
  tested = true;
  const [init, complete, step] = movingMedian(3)([() => [], xs => xs, (xs, x) => xs.concat([x])]);
  result = JSON.stringify(complete([1,2,3].reduce(step, init())));
  expected = "[2]";
};

export const directWindow = () => {
  tested = true;
  result = JSON.stringify([...movingMedian(3, [1,2,3])]);
  expected = "[2]";
};

export const oneMedian = () => !tested || result === expected;
