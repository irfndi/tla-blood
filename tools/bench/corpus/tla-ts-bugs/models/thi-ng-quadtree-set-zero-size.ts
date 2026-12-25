import { NdQuadtreeSet } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const addMarker = () => {
  const tree = NdQuadtreeSet.fromMinMax([0, 0], [10, 10]);
  tree.add([2, 3]);
  tested = true;
  result = String(tree.size);
  expected = String([...tree].length);
};

export const removeMarker = () => {
  const tree = NdQuadtreeSet.fromMinMax([0, 0], [10, 10]);
  tree.add([2, 3]);
  tree.remove([2, 3]);
  tested = true;
  result = String(tree.size);
  expected = String([...tree].length);
};

export const sizeMatchesMarkers = () => !tested || result === expected;
