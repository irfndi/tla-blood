import { Polygon, point } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const completeLap = () => {
  tested = true;
  const face = new Polygon().addFace([point(0, 0), point(3, 0), point(3, 1)]);
  const p = face.pointAtLength(face.perimeter);
  result = p === null ? "null" : String(p.x) + "," + String(p.y);
  expected = "0,0";
};

export const startOfLap = () => {
  tested = true;
  const face = new Polygon().addFace([point(0, 0), point(3, 0), point(3, 1)]);
  const p = face.pointAtLength(0);
  result = p === null ? "null" : String(p.x) + "," + String(p.y);
  expected = "0,0";
};

export const closedOutline = () => !tested || result === expected;
