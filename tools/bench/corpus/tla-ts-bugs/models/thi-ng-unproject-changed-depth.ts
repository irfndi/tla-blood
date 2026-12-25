import { project3, unproject } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const centerPoint = () => {
  tested = true;
  const m = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
  const view = [320, 0, 0, -240, 320, 240];
  const screen = project3([], m, view, [0, 0, 0]);
  result = unproject([], m, view, screen, true).join(",");
  expected = "0,0,0";
};

export const farPoint = () => {
  tested = true;
  const m = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
  const view = [320, 0, 0, -240, 320, 240];
  const screen = project3([], m, view, [0, 0, 1]);
  result = unproject([], m, view, screen, true).join(",");
  expected = "0,0,1";
};

export const positionSurvives = () => !tested || result === expected;
