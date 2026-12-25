import Matrix from "./package/src/matrix.js";

export const run = (n: number) => new Matrix([[1, 0, 0, n], [0, 0, 0, 1]]).reducedEchelonForm().get(0, 3);