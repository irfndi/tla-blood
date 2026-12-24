import { toCardinal } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const countPeople = () => {
  tested = true;
  result = toCardinal(200000, { gender: "feminine" });
  expected = "doscientas mil";
};

export const countBooks = () => {
  tested = true;
  result = toCardinal(200000, { gender: "masculine" });
  expected = "doscientos mil";
};

export const hundredsAgree = () => !tested || result === expected;
