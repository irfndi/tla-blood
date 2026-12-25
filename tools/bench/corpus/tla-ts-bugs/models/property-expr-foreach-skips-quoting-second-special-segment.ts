import expr from "./package/index.js";
import compiler from "./package/compiler.js";

let tested = false;
let quoted = "";
let value = "";
let expectedFlags = "";

export const walkDashedPath = () => {
  expectedFlags = "true,true";
  tested = true;
  const flags = [];
  expr.forEach("first-name.last-name", (part, isBracket) => flags.push(isBracket));
  quoted = flags.join(",");
  try {
    value = String(compiler.getter("first-name.last-name", true)({ "first-name": { "last-name": 3 } }));
  } catch (error) {
    value = String(error);
  }
};

export const walkSingleDash = () => {
  expectedFlags = "true,false";
  tested = true;
  const flags = [];
  expr.forEach("first-name.last", (part, isBracket) => flags.push(isBracket));
  quoted = flags.join(",");
  value = String(compiler.getter("first-name.last", true)({ "first-name": { last: 3 } }));
};

export const quotesEverySpecialSegment = () => !tested || (quoted === expectedFlags && value === "3");
