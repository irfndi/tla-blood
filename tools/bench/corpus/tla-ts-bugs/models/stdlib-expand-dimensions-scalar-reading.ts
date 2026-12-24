import expandDimensions from "./module.js";
import ndarray from "./node_modules/@stdlib/ndarray-base-ctor/lib/index.js";

let tested = false;
let result = "";
let expected = "";

export const rowMajor = () => {
  const x = ndarray("generic", [12], [], [0], 0, "row-major");
  tested = true;
  result = String(expandDimensions(x, 0, false).get(0));
  expected = String(x.get());
};

export const columnMajor = () => {
  const x = ndarray("generic", [12], [], [0], 0, "column-major");
  tested = true;
  result = String(expandDimensions(x, 0, false).get(0));
  expected = String(x.get());
};

export const retainedReading = () => !tested || result === expected;
