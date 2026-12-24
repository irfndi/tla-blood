import {} from "node:path";

Object.defineProperty(globalThis, "Buffer", { value: undefined, configurable: true, writable: true });
Object.defineProperty(globalThis, "process", { value: undefined, configurable: true, writable: true });

const { default: isEqual } = await import("./module.js");

let tested = false;
let isEqualMap = false;
let swapped = false;

export const compare = (swap: boolean, reverse: boolean) => {
  const original = new Map([
    ["red", "blue"],
    ["gold", "green"],
  ]);
  const pair: [string, string] = swap ? ["blue", "red"] : ["red", "blue"];
  const entries: [string, string][] = [pair, ["gold", "green"]];
  swapped = swap;
  isEqualMap = isEqual(original, new Map(reverse ? entries.reverse() : entries));
  tested = true;
};

export const respectsKeys = () => !tested || isEqualMap === !swapped;
