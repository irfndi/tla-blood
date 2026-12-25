import { edges, rect } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const preview = () => {
  tested = true;
  result = JSON.stringify([...edges(rect([6, 2], { __samples: 4 }))][1]);
  expected = "[[6,0],[6,2]]";
};

export const plain = () => {
  tested = true;
  result = JSON.stringify([...edges(rect([6, 2]))][1]);
  expected = "[[6,0],[6,2]]";
};

export const rightEdge = () => !tested || result === expected;
