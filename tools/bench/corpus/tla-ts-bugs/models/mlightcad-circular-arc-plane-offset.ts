import { AcGeCircArc3d } from "./module.js";

let tested = false;
let result = 0;
let expected = 0;

function startDistance(x: number, y: number) {
  const arc = new AcGeCircArc3d(
    { x, y, z: 0 }, 2, 0, Math.PI,
    { x: 0, y: 0, z: 1 }, { x: 1, y: 0, z: 0 }
  );
  return arc.plane.distanceToPoint(arc.startPoint);
}

export const movedArc = () => {
  tested = true;
  result = startDistance(3, 4);
  expected = 0;
};

export const centeredArc = () => {
  tested = true;
  result = startDistance(0, 0);
  expected = 0;
};

export const startLiesInPlane = () => !tested || result === expected;
