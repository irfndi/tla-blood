import { BoundingBox } from "./package/src/core/shape/bounding-box.js";
import { Vec3 } from "./package/src/core/math/vec3.js";
import { Mat4 } from "./package/src/core/math/mat4.js";

let tested = false;
let result = "";
let expected = "";

export const unequalScales = () => {
  tested = true;
  const source = new BoundingBox(new Vec3(5, 0, 0));
  const matrix = new Mat4().set([3, 4, 0, 0, -8, 6, 0, 0, 0, 0, 5, 0, 0, 0, 0, 1]);
  const bounds = new BoundingBox();
  bounds.setFromTransformedAabb(source, matrix, true);
  result = String(bounds.containsPoint(new Vec3(3, 4, 0)));
  expected = "true";
};

export const equalScales = () => {
  tested = true;
  const source = new BoundingBox(new Vec3(5, 0, 0));
  const matrix = new Mat4().set([3, 4, 0, 0, -4, 3, 0, 0, 0, 0, 5, 0, 0, 0, 0, 1]);
  const bounds = new BoundingBox();
  bounds.setFromTransformedAabb(source, matrix, true);
  result = String(bounds.containsPoint(new Vec3(3, 4, 0)));
  expected = "true";
};

export const includesCenter = () => !tested || result === expected;
