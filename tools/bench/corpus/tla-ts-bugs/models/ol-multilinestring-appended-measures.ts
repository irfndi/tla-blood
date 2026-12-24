import { LineString, MultiLineString } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const appendMeasuredLine = () => {
  if (tested) return;
  tested = true;
  const route = new MultiLineString([], "XYM");
  route.appendLineString(new LineString([[0, 0, 0], [6, 0, 12]], "XYM"));
  result = String(route.getLength());
  expected = "6";
};

export const constructMeasuredLine = () => {
  if (tested) return;
  tested = true;
  const route = new MultiLineString([[[0, 0, 0], [6, 0, 12]]], "XYM");
  result = String(route.getLength());
  expected = "6";
};

export const lengthUsesMapCoordinates = () => !tested || result === expected;
