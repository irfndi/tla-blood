import { GridResourceStringsRO } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const minimum = () => {
  tested = true;
  result = GridResourceStringsRO.grid_pivot_aggregate_min;
  expected = "Minim";
};

export const maximum = () => {
  tested = true;
  result = GridResourceStringsRO.grid_pivot_aggregate_max;
  expected = "Maxim";
};

export const summaryMinimum = () => {
  tested = true;
  result = GridResourceStringsRO.grid_summary_min;
  expected = "Min";
};

export const summaryMaximum = () => {
  tested = true;
  result = GridResourceStringsRO.grid_summary_max;
  expected = "Max";
};

export const labelMatchesExtremum = () => !tested || result === expected;
