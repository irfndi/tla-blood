import { polygonTangents } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function view(rings: number[][][]) {
  try {
    const points = polygonTangents([5, 5], {type: "Polygon", coordinates: rings});
    return JSON.stringify(points.features.map(p => p.geometry.coordinates));
  } catch (error) {
    return error.name;
  }
}

export const courtyard = () => {
  tested = true;
  result = String(view([[[0,0],[8,0],[0,8],[0,0]], [[2,2],[2,3],[3,3],[3,2],[2,2]]]));
  expected = "[[0,8],[8,0]]";
};

export const solid = () => {
  tested = true;
  result = String(view([[[0,0],[8,0],[0,8],[0,0]]]));
  expected = "[[0,8],[8,0]]";
};

export const sameSightLines = () => !tested || result === expected;
