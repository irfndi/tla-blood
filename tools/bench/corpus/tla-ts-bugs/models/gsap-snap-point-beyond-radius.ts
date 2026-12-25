import { gsap } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const outsideRadius = () => {
  tested = true;
  result = JSON.stringify(gsap.utils.snap({values: [{x: 15000, y: 0}], radius: 10000}, {x: 0, y: 0}));
  expected = '{"x":0,"y":0}';
};

export const insideRadius = () => {
  tested = true;
  result = JSON.stringify(gsap.utils.snap({values: [{x: 15000, y: 0}], radius: 10000}, {x: 7500, y: 0}));
  expected = '{"x":15000,"y":0}';
};

export const respectsRadius = () => !tested || result === expected;
