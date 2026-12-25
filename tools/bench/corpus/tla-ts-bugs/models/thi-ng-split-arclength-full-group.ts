import { splitArcLength } from "./module.js";
import { Group } from "@thi.ng/geom/api/group";
import { Polyline } from "@thi.ng/geom/api/polyline";

let tested = false;
let result = "";
let expected = "";

const measure = (a: number, b: number) => {
  const strokes = new Group({}, [
    new Polyline([[0,0],[a,0]]),
    new Polyline([[0,1],[b,1]])
  ]);
  const passes = splitArcLength(strokes, 4);
  return String(passes.children.map((pass: Group) =>
    pass.children.reduce((sum: number, stroke: Polyline) => {
      const pts = stroke.points;
      return sum + (pts.length ? pts[pts.length - 1][0] - pts[0][0] : 0);
    }, 0)
  ));
};

export const exactFit = () => {
  tested = true;
  result = measure(4, 3);
  expected = "4,3";
};

export const partialFit = () => {
  tested = true;
  result = measure(3, 4);
  expected = "4,3";
};

export const passesRespectLimit = () => !tested || result === expected;
