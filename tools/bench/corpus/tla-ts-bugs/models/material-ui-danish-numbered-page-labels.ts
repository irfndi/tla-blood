import { daDK } from "./module.js";

const units = (label: string) => label.split("").map((letter) => letter.charCodeAt(0)).join(",");

let tested = false;
let result = "";
let expected = "";

export const currentPage = () => {
  tested = true;
  result = daDK.components.MuiPagination.defaultProps.getItemAriaLabel("page", 3, true);
  expected = "side 3";
};

export const numberedPage = () => {
  tested = true;
  result = units(daDK.components.MuiPagination.defaultProps.getItemAriaLabel("page", 3, false));
  expected = units("Gå til side 3");
};

export const nextPage = () => {
  tested = true;
  result = units(daDK.components.MuiPagination.defaultProps.getItemAriaLabel("next", 4, false));
  expected = units("Gå til den næste side");
};

export const labelMatchesDanish = () => !tested || result === expected;
