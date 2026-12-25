import { fa } from "./module.js";

let token = "";
let result = false;
let expected = false;

export const totalPages = () => {
  token = "{1}";
  result = fa.pager.currentPageInfo.includes(token);
  expected = true;
};

export const currentPage = () => {
  token = "{0}";
  result = fa.pager.currentPageInfo.includes(token);
  expected = true;
};

export const hasPageField = () => result === expected;
