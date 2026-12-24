import ptBR from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const upperLimit = () => {
  tested = true;
  result = ptBR["Filters:conditions.lessThanOrEqualTo"];
  expected = "Menor ou igual a";
};

export const lowerLimit = () => {
  tested = true;
  result = ptBR["Filters:conditions.greaterThanOrEqualTo"];
  expected = "Maior ou igual a";
};

export const matchesComparison = () => !tested || result === expected;
