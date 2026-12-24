import buffer from "./node_modules/buffer/index.js";

Object.defineProperty(globalThis, "Buffer", { value: buffer.Buffer, writable: true, configurable: true });

Object.defineProperty(globalThis, "localStorage", { value: undefined, configurable: true });

const concat = (await import("./module.js")).default;

let tested = false;
let bufferThenString = "";
let splitCharacter = "";
let expectedSplit = "";

const collect = (parts) => {
  const stream = concat({ encoding: "string" });
  for (const part of parts) stream.body.push(part);
  try {
    return stream.getBody();
  } catch (error) {
    return "threw " + error.name;
  }
};

export const check = () => {
  tested = true;
  const euro = buffer.Buffer.from("\u20AC");
  bufferThenString = collect([buffer.Buffer.from("ab"), "cd"]);
  splitCharacter = encodeURIComponent(collect(["x", euro.subarray(0, 1), euro.subarray(1)]));
  expectedSplit = "x%E2%82%AC";
};

export const stringFirstAndBuffersOnly = () => {
  tested = true;
  const euro = buffer.Buffer.from("\u20AC");
  bufferThenString = collect(["ab", buffer.Buffer.from("cd")]);
  splitCharacter = encodeURIComponent(collect([euro.subarray(0, 1), euro.subarray(1)]));
  expectedSplit = "%E2%82%AC";
};

export const holds = () => !tested || (bufferThenString === "abcd" && splitCharacter === expectedSplit);
