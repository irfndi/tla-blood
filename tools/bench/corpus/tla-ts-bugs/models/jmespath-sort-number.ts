import jmespath from "./module.js";

let sorted = "";
let expected = "";

export const SortValues = () => {
  sorted = JSON.stringify(jmespath.search([10, 9, 100], "sort(@)"));
  expected = "[9,10,100]";
};

export const SortStrings = () => {
  sorted = JSON.stringify(jmespath.search(["b", "a"], "sort(@)"));
  expected = '["a","b"]';
};

export const ordersNumbers = () => sorted === expected;
