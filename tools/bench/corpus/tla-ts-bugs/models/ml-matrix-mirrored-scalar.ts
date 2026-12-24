import { SymmetricMatrix } from "./package/src/symmetricMatrix.js";

export const run = (n: number) => new SymmetricMatrix([[1, n], [n, 1]]).mul(3).get(0, 1);