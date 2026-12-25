import { create, decompose, fromRotationTranslationScale } from "./package/src/mat4.js";

export const run = (n: number) => {
  const rotation = [0, 0, 0, 1], position = [2, 3, 4], scale = [-n, 2, 3];
  const input = fromRotationTranslationScale(create(), rotation, position, scale);
  decompose(rotation, position, scale, input);
  return fromRotationTranslationScale(create(), rotation, position, scale)[0];
};