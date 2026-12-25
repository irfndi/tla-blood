import Bounds from "./package/packages/vega-scenegraph/src/Bounds.js";
import boundContext from "./package/packages/vega-scenegraph/src/bound/boundContext.js";

let tested = false;
let result = "";
let expected = "";

export const rotateMarker = () => {
  const b = new Bounds();
  boundContext(b, 90).arc(12, 0, 3, 0, 2 * Math.PI);
  tested = true;
  result = String(b.y2);
  expected = "15";
};

export const placeMarker = () => {
  const b = new Bounds();
  boundContext(b, 0).arc(0, 12, 3, 0, 2 * Math.PI);
  tested = true;
  result = String(b.y2);
  expected = "15";
};

export const markerBottom = () => !tested || result === expected;
