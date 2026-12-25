import EventEmitter from "./module.js";

let calls = 0;
let didEmit = false;

export const emit = (isNested: boolean) => {
  const bus = new EventEmitter();
  calls = 0;
  bus.once("ready", () => { if (isNested) bus.emit("ready"); });
  bus.once("ready", () => { calls++; });
  bus.emit("ready");
  didEmit = true;
};

export const callsOnce = () => !didEmit || calls === 1;