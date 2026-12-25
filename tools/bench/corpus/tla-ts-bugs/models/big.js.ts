import Big from "./package/big.mjs";

let nearest = 0;
let expected = 0;

export const roundRoot = (index: 0 | 1 | 2) => {
  const Decimal = Big();
  Decimal.DP = 0;
  Decimal.RM = 1;
  const inputs = ["2.2499999999999999", "2.25", "2.2500000000000001"];
  const value = new Decimal(inputs[index]);
  nearest = value.sqrt().toNumber();
  expected = value.lt("2.25") ? 1 : 2;
};

export const roundsToNearest = () => nearest === expected;