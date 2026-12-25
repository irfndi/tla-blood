import { TinyColor } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const clearOnClear = () => {
  tested = true;
  const overlay = new TinyColor({ r: 255, g: 0, b: 0, a: 0 });
  result = overlay.onBackground({ r: 0, g: 0, b: 255, a: 0 }).toHex8();
  expected = "0000ff00";
};

export const clearOnOpaque = () => {
  tested = true;
  const overlay = new TinyColor({ r: 255, g: 0, b: 0, a: 0 });
  result = overlay.onBackground({ r: 0, g: 0, b: 255, a: 1 }).toHex8();
  expected = "0000ffff";
};

export const keepBlueBackground = () => !tested || result === expected;
