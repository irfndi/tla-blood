import EventEmitter from "./package/index.js";

let calls = 0;
let didEmit = false;

export const emit = (isNested: boolean, hasExtraListener: boolean) => {
  calls = 0;
  const bus = new EventEmitter();
  bus.once("ready", () => {
    if (isNested) bus.emit("ready");
  });
  bus.once("ready", () => { calls++; });
  if (hasExtraListener) bus.on("ready", () => {});
  bus.emit("ready");
  didEmit = true;
};

export const runsOnce = () => !didEmit || calls === 1;