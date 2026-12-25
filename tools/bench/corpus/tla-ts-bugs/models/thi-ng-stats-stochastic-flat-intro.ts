import { stochastic } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const quietIntro = () => {
  tested = true;
  result = String([...stochastic(2, 2, 2, [0, 0, 0.25, 0.5, 1])][1].d2);
  expected = "1";
};

export const risingOnly = () => {
  tested = true;
  result = String([...stochastic(2, 2, 2, [0, 0.25, 0.5, 1])][0].d2);
  expected = "1";
};

export const averageRecovers = () => !tested || result === expected;
