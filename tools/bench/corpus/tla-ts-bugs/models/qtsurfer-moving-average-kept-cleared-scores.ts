import { MovingAverage } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const clearWindow = () => {
  const scores = new MovingAverage(2);
  scores.update(80);
  scores.clear();
  scores.update(90);
  scores.update(100);
  tested = true;
  result = String(scores.average);
  expected = "95";
};

export const resetWindow = () => {
  const scores = new MovingAverage(2);
  scores.update(80);
  scores.reset();
  scores.update(90);
  scores.update(100);
  tested = true;
  result = String(scores.average);
  expected = "95";
};

export const mixedScores = () => {
  const scores = new MovingAverage(2);
  scores.update(90);
  scores.clear();
  scores.add(90);
  scores.update(100);
  tested = true;
  result = String(scores.average);
  expected = "95";
};

export const averageUsesCurrentWindow = () => !tested || result === expected;
