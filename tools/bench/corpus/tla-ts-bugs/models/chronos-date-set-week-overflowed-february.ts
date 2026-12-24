import { Chronos } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const monthEnd = () => {
  tested = true;
  result = new Chronos(2025, 1, 31).setWeek(6).toISOString();
  expected = "2025-02-03T00:00:00.000Z";
};

export const midMonth = () => {
  tested = true;
  result = new Chronos(2025, 1, 15).setWeek(6).toISOString();
  expected = "2025-02-03T00:00:00.000Z";
};

export const sameMonday = () => !tested || result === expected;
