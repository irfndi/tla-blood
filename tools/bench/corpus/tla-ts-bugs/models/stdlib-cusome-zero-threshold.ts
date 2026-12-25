import cusome from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const restDay = () => {
  tested = true;
  result = JSON.stringify(cusome([false, true], 0));
  expected = "[true,true]";
};

export const firstTaskDone = () => {
  tested = true;
  result = JSON.stringify(cusome([true, false], 1));
  expected = "[true,true]";
};

export const targetMetThroughout = () => !tested || result === expected;
