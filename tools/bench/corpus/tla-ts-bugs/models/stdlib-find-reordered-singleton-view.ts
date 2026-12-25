import run from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const stationView = () => {
  tested = true;
  result = String(run([{data: [1,2,3,4], shape: [2,1,2], strides: [2,0,1], offset: 0, order: "row-major", dtype: "generic"}, {data: [-1], shape: [], strides: [0], offset: 0, order: "row-major", dtype: "generic"}], v => v > 1));
  expected = "2";
};

export const packedView = () => {
  tested = true;
  result = String(run([{data: [1,2,3,4], shape: [2,1,2], strides: [2,2,1], offset: 0, order: "row-major", dtype: "generic"}, {data: [-1], shape: [], strides: [0], offset: 0, order: "row-major", dtype: "generic"}], v => v > 1));
  expected = "2";
};

export const firstMatch = () => !tested || result === expected;
