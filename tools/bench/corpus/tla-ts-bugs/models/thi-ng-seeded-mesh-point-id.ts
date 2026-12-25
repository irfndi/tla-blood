import { MeshTessellation } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const seededTriangle = () => {
  const mesh = new MeshTessellation(2, [[0, 0], [2, 0], [0, 2]], [[0, 1, 2]]);
  tested = true;
  result = JSON.stringify(mesh.pointsForIDs([mesh.addPoint([2, 2])]));
  expected = "[[2,2]]";
};

export const builtTriangle = () => {
  const mesh = new MeshTessellation(2);
  mesh.addPoints([[0, 0], [2, 0], [0, 2]]);
  mesh.addFaces([[0, 1, 2]]);
  tested = true;
  result = JSON.stringify(mesh.pointsForIDs([mesh.addPoint([2, 2])]));
  expected = "[[2,2]]";
};

export const cornerMatches = () => !tested || result === expected;
