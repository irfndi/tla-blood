import { Ellipse, Line, Polyline, intersection } from "./module.js";

let tested = false;
let result = false;
let expected = false;

export const insideLine = () => {
  tested = true;
  const oval = new Ellipse({ x: 0, y: 0 }, 4, 2);
  result = intersection.exists(oval, new Line({ x: -1, y: 0 }, { x: 1, y: 0 }));
  expected = true;
};

export const insidePolyline = () => {
  tested = true;
  const oval = new Ellipse({ x: 0, y: 0 }, 4, 2);
  result = intersection.exists(oval, new Polyline([{ x: -1, y: 0 }, { x: 1, y: 0 }]));
  expected = true;
};

export const outsideLine = () => {
  tested = true;
  const oval = new Ellipse({ x: 0, y: 0 }, 4, 2);
  result = intersection.exists(oval, new Line({ x: -1, y: 3 }, { x: 1, y: 3 }));
  expected = false;
};

export const roundedOutside = () => {
  tested = true;
  const radius = 6910547732798006;
  const x = 688954131299847;
  const y = 6876118976009980;
  const circle = new Ellipse({ x: 0, y: 0 }, radius, radius);
  result = intersection.exists(circle, new Line({ x, y }, { x: x + 1, y }));
  expected = false;
};

export const intersectionMatchesPosition = () => !tested || result === expected;
