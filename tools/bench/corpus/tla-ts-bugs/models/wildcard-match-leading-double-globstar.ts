import wcmatch from "./module.js";

let result = "";
let expected = "";

export const checkDoubleGlobstar = () => {
  result = String(wcmatch("**/**/*.js")("src/index.js"));
  expected = "true";
};

export const checkSingleGlobstar = () => {
  result = String(wcmatch("**/*.js")("src/index.js"));
  expected = "true";
};

export const emptyDirectory = () => {
  result = String(wcmatch("**/**/")(""));
  expected = "false";
};

export const namedDirectory = () => {
  result = String(wcmatch("**/**/")("src/"));
  expected = "true";
};

export const missingSlash = () => {
  result = String(wcmatch("**/**/")("src"));
  expected = "false";
};

export const zeroSegments = () => {
  result = String(wcmatch("**/**")(""));
  expected = "true";
};

export const leadingGlobstarsMatch = () => result === expected;
