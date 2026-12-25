import run from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const linearRead = () => {
  tested = true;
  result = String(run("generic", [5,6,7,8], [2,2], [3,0], 0, "row-major").iget(1));
  expected = "5";
};

export const rowColumnRead = () => {
  tested = true;
  result = String(run("generic", [5,6,7,8], [2,2], [3,0], 0, "row-major").get(0, 1));
  expected = "5";
};

export const firstReading = () => !tested || result === expected;
