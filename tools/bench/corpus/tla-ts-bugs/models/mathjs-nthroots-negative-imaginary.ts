import { createNthRoots } from "./module.js";
import { createComplexClass } from "./package/src/type/complex/Complex.js";
import { createTyped } from "./package/src/core/function/typed.js";
import { DEFAULT_CONFIG as config } from "./package/src/core/config.js";
import { createNumber } from "./package/src/type/number.js";
import { createNumeric } from "./package/src/function/utils/numeric.js";
import { createDivideScalar } from "./package/src/function/arithmetic/divideScalar.js";

const Complex = createComplexClass({});
const typed = createTyped({ Complex });

const number = createNumber({ typed });
const numeric = createNumeric({ number });
const divideScalar = createDivideScalar({ typed, numeric });

const nthRoots = createNthRoots({ Complex, typed, divideScalar, config });

let tested = false;
let result = "";
let expected = "";

export const negativeImaginary = () => {
  tested = true;
  result = String(nthRoots(new Complex(0, -8), 3).filter(x => x.re > 1).length);
  expected = "1";
};

export const positiveImaginary = () => {
  tested = true;
  result = String(nthRoots(new Complex(0, 8), 3).filter(x => x.re > 1).length);
  expected = "1";
};

export const oneRightVertex = () => !tested || result === expected;
