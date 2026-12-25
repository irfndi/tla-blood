import BitVector from "./package/bit-vector.js";

export const run = (n: number) => {
  const bits = new BitVector(n);
  bits.push(1);
  bits.pop();
  bits.push(0);
  return bits.get(n);
};