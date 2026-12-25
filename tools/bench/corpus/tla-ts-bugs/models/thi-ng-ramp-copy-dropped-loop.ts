import { linear, wrap } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const duplicate = () => {
  tested = true;
  result = String(linear([[0, 0], [20, 100]], { domain: wrap }).copy().at(30));
  expected = "50";
};

export const original = () => {
  tested = true;
  result = String(linear([[0, 0], [20, 100]], { domain: wrap }).at(30));
  expected = "50";
};

export const loopPosition = () => !tested || result === expected;
