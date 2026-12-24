import { times } from "./module.js";

let product = 1;

export const scale = (uppercase: boolean, tenths: boolean) => {
  const text = (uppercase ? "1E-" : "1e-") + (tenths ? 1 : 2);
  product = times(text, tenths ? 10 : 100);
};

export const cancelsExponent = () => product === 1;