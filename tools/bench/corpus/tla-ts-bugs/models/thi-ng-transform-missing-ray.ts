import { ray, transform, translate } from "./module.js";

let tested = false;
let result = "";
let expected = "";

const move = (matrix) => {
  const beam = ray([1, 2], [1, 0]);
  try {
    const moved = matrix
      ? transform(beam, [1, 0, 0, 1, 4, 5])
      : translate(beam, [4, 5]);
    return moved.pos.join(",") + "/" + moved.dir.join(",");
  } catch (error) {
    return error.name;
  }
};

export const matrixMove = () => {
  tested = true;
  result = move(true);
  expected = "5,7/1,0";
};

export const offsetMove = () => {
  tested = true;
  result = move(false);
  expected = "5,7/1,0";
};

export const keepsRay = () => !tested || result === expected;
