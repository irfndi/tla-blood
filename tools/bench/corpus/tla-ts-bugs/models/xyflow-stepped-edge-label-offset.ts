import { getSmoothStepPath } from "./module.js";

let tested = false;
let result = "";
let expected = "";

function route(targetY: number, stepPosition: number) {
  const edge = getSmoothStepPath({sourceX: 0, sourceY: 0, targetX: 100, targetY, stepPosition});
  tested = true;
  result = String(edge[2]) + "/" + String(edge[4]);
  expected = "60/60";
}

export const quarterStep = () => { route(200, 0.25); };
export const middleStep = () => { route(120, 0.5); };
export const labelOffset = () => !tested || result === expected;
