import idID from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const showMore = () => {
  tested = true;
  result = idID.tableForm.collapsed;
  expected = "Lebih banyak";
};

export const showFewer = () => {
  tested = true;
  result = idID.tableForm.expand;
  expected = "Lebih sedikit";
};

export const search = () => {
  tested = true;
  result = idID.tableForm.search;
  expected = "Cari";
};

export const labelMatchesAction = () => !tested || result === expected;
