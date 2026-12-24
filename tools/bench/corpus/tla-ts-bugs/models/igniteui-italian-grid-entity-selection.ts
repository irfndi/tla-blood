import { GridResourceStringsIT as grid } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const units = (s: string) => s.split("").map(c => c.charCodeAt(0)).join(",");

export const selectEntity = () => {
  tested = true;
  result = units(grid.grid_advanced_filter_select_entity);
  expected = units("Seleziona entità");
};

export const queryResults = () => {
  tested = true;
  result = units(grid.grid_advanced_filter_query_value_placeholder);
  expected = units("Risultati della sottoquery");
};

export const labelMatchesTask = () => !tested || result === expected;
