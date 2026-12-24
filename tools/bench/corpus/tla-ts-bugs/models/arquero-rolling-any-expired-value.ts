import { aggregateFunctions } from "./package/src/op/aggregate-functions.js";

let tested = false;
let result = "";
let expected = "";

function lastCode(current: number) {
  const op = aggregateFunctions.any.create();
  const state = { valid: 0, count: 0, stream: true };
  op.init(state);
  const values = [3, current, current];
  let code;
  for (let i = 0; i < values.length; i++) {
    if (i === 2) {
      state.count--;
      state.valid--;
      op.rem(state, values[0]);
    }
    state.count++;
    state.valid++;
    op.add(state, values[i]);
    code = op.value(state);
  }
  return code;
}

export const changedStatus = () => {
  tested = true;
  result = String(lastCode(5));
  expected = "5";
};

export const steadyStatus = () => {
  tested = true;
  result = String(lastCode(3));
  expected = "3";
};

export const inCurrentWindow = () => !tested || result === expected;
