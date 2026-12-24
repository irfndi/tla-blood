import Timecode from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const copyHighFrame = () => {
  tested = true;
  result = String(new Timecode(new Timecode(45, 60)).frameCount());
  expected = "45";
};

export const copyLowFrame = () => {
  tested = true;
  result = String(new Timecode(new Timecode(15, 60)).frameCount());
  expected = "15";
};

export const copyPreservesFrameCount = () => !tested || result === expected;
