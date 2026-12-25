import MidiWriter from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const scheduledPair = () => {
  tested = true;
  result = String(new MidiWriter.Track().addEvent(new MidiWriter.NoteEvent({ pitch: ["C4", "D4"], duration: "4", sequential: true, startTick: 64 })).buildData().tickPointer);
  expected = "320";
};

export const pairAfterRest = () => {
  tested = true;
  result = String(new MidiWriter.Track().addEvent(new MidiWriter.NoteEvent({ pitch: ["C4", "D4"], duration: "4", sequential: true, wait: "8" })).buildData().tickPointer);
  expected = "320";
};

export const twoQuarterNotes = () => !tested || result === expected;
