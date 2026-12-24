import { line, polyline, subdivCurve, SUBDIV_MID } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const split = (edge) => {
  try {
    const shape = subdivCurve(edge, SUBDIV_MID);
    return shape.type + "/" + shape.points[1].join(",");
  } catch (error) {
    return error.name;
  }
};

export const straightEdge = () => {
  tested = true;
  result = split(line([0, 0], [8, 0]));
  expected = "polyline/4,0";
};

export const openChain = () => {
  tested = true;
  result = split(polyline([[0, 0], [8, 0]]));
  expected = "polyline/4,0";
};

export const insertsMidpoint = () => !tested || result === expected;
