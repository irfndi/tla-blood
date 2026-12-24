import { GridResourceStringsNB as grid } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const units = (s: string) => s.split("").map(c => c.charCodeAt(0)).join(",");

export const moveRight = () => {
  tested = true;
  result = units(grid.grid_excel_filter_moving_right_short);
  expected = units("høyre");
};

export const moveLeft = () => {
  tested = true;
  result = units(grid.grid_excel_filter_moving_left_short);
  expected = units("venstre");
};

export const directionMatchesMove = () => !tested || result === expected;
