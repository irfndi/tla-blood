import { parameterize } from "./module.js";

let text = "";
let expected = "";

const run = (separator: string) => {
  try {
    return parameterize("Donald E. Knuth", { separator });
  } catch (error) {
    return "threw " + (error as Error).name;
  }
};

export const checkPlusSeparator = () => {
  text = run("+");
  expected = "donald+e+knuth";
};

export const checkUnderscoreSeparator = () => {
  text = run("_");
  expected = "donald_e_knuth";
};

export const acceptsDocumentedSeparator = () => text === expected;
