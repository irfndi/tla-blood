import { adsr } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const silentSustain = () => {
  tested = true;
  const env = adsr({ a: 2, d: 3, s: 0, slen: 2, r: 4 });
  env.take(32);
  result = String(env.isDone());
  expected = "true";
};

export const halfSustain = () => {
  tested = true;
  const env = adsr({ a: 2, d: 3, s: 0.5, slen: 2, r: 4 });
  env.take(32);
  result = String(env.isDone());
  expected = "true";
};

export const waitForRelease = () => {
  tested = true;
  const env = adsr({ a: 2, d: 3, s: 0, r: 64 });
  env.take(32);
  env.release();
  env.take(63);
  result = String(env.isDone());
  expected = "false";
};

export const changeAndReset = () => {
  tested = true;
  const env = adsr({ a: 2, d: 3, s: 0, r: 4 });
  env.take(32);
  env.release();
  env.next();
  env.setRelease(64);
  env.release();
  env.take(7);
  const first = env.isDone();
  env.reset();
  env.take(32);
  env.release();
  env.take(8);
  result = String(first) + "/" + String(env.isDone());
  expected = "true/false";
};

export const envelopeFinished = () => !tested || result === expected;
