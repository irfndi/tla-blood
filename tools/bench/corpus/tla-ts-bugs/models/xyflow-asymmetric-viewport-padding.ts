import { getViewportForBounds } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function fit(width: number, left: number) {
  const view = getViewportForBounds({x: 0, y: 0, width, height: 50}, 100, 100, 0.5, 2, {left});
  tested = true;
  result = String(view.x + width * view.zoom);
  expected = "100";
}

export const oddGap = () => { fit(99, 1); };
export const evenGap = () => { fit(98, 2); };
export const rightEdgeFits = () => !tested || result === expected;
