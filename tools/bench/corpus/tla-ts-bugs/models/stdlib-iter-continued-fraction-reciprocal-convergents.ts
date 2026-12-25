import iterContinuedFractionSeq from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const fiveEighths = () => {
  const it = iterContinuedFractionSeq(0.625, { returns: "convergents" });
  it.next();
  it.next();
  result = String(it.next().value);
  expected = "0.5";
  tested = true;
};

export const oneAndFiveEighths = () => {
  const it = iterContinuedFractionSeq(1.625, { returns: "convergents" });
  it.next();
  it.next();
  result = String(it.next().value);
  expected = "1.5";
  tested = true;
};

export const matchesThirdConvergent = () => !tested || result === expected;
