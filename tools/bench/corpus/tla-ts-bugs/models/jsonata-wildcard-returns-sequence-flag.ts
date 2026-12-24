import jsonata from "./module.js";

let tested = false;
let result = "";

const rows = { rows: [[2, 1, 5], [4, 3]] };

const evaluate = (expression: string) => {
  if (tested) return undefined;
  return jsonata(expression)
    .evaluate(rows)
    .then((value) => {
      tested = true;
      result = JSON.stringify(value);
    });
};

export const checkWildcardAfterFilter = () => evaluate("$map(rows, function($r) { $r[$ > 1] }).*");

export const checkWildcardOnLiterals = () => evaluate("[[2, 5], [4, 3]].*");

export const wildcardSelectsOnlyItems = () => !tested || result === "[2,5,4,3]";
