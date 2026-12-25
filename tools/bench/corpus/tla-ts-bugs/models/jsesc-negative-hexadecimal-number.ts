import buffer from "./node_modules/buffer/index.js";
import jsesc from "./package/jsesc.js";

Object.defineProperty(globalThis, "Buffer", { value: buffer.Buffer, writable: true, configurable: true });

let expected = "";
let text = "";

export const checkNegativeHex = () => {
  expected = "-0xA";
  text = jsesc(-10, { numbers: "hexadecimal" });
};

export const checkPositiveHex = () => {
  expected = "0xA";
  text = jsesc(10, { numbers: "hexadecimal" });
};

export const keepsSignBeforePrefix = () => text === expected;
