import run from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const thirdAxis = () => {
  tested = true;
  result = run({data: [8], shape: [1,1,1,1,1,1,1,1,1,1,1], strides: [1,1,1,1,1,1,1,1,1,1,1], offset: 0, order: "row-major", dtype: "generic"}, [1,1,1,1,1,1,1,1,1,1,3], [-9,-1]).shape.join(",");
  expected = "1,1,1,1,1,1,1,1,1,1,1";
};

export const secondAxis = () => {
  tested = true;
  result = run({data: [8], shape: [1,1,1,1,1,1,1,1,1,1,1], strides: [1,1,1,1,1,1,1,1,1,1,1], offset: 0, order: "row-major", dtype: "generic"}, [1,1,1,1,1,1,1,1,1,1,3], [-10,-1]).shape.join(",");
  expected = "1,1,1,1,1,1,1,1,1,1,1";
};

export const retainedShape = () => !tested || result === expected;
