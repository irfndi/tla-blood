import removeSingletonDimensions from "./module.js";
import ndarray from "./node_modules/@stdlib/ndarray-base-ctor/lib/index.js";

let tested = false;
let result = "";
let expected = "";

export const singleCell = () => {
  const x = ndarray("generic", [12], [1, 1], [1, 1], 0, "row-major");
  tested = true;
  result = JSON.stringify(removeSingletonDimensions(x).strides);
  expected = "[0]";
};

export const existingScalar = () => {
  const x = ndarray("generic", [12], [], [0], 0, "row-major");
  tested = true;
  result = JSON.stringify(removeSingletonDimensions(x).strides);
  expected = "[0]";
};

export const scalarStrides = () => !tested || result === expected;
