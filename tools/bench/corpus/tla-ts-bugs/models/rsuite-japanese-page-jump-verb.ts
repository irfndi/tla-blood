import locale from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const jumpLabel = () => {
  tested = true;
  result = String(locale.Pagination.skip.charCodeAt(4));
  expected = "34892";
};

export const nextLabel = () => {
  tested = true;
  result = String(locale.Pagination.next.charCodeAt(0));
  expected = "27425";
};

export const labelsDescribeNavigation = () => !tested || result === expected;
