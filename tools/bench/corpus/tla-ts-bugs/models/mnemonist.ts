import CircularBuffer from "./module.js";

let readings = "";
let expected = "";

export const load = (capacity: 2 | 3 | 4) => {
  const values = [1, 2, 3];
  const buffer = CircularBuffer.from(values, Array, capacity);
  readings = buffer.toArray().join(",");
  expected = values.slice(-capacity).join(",");
};

export const keepsLatest = () => readings === expected;