import { EventTarget, Event } from "./module.js";

let tested = false;
let removesSecond = false;
let firstDispatch = "";
let secondDispatch = "";

export const check = () => {
  tested = true;
  removesSecond = true;
  const target = new EventTarget();
  let calls = [];
  const second = () => calls.push("second");
  const first = () => {
    calls.push("first");
    target.removeEventListener("ping", second);
  };
  const third = () => calls.push("third");
  target.addEventListener("ping", first);
  target.addEventListener("ping", second);
  target.addEventListener("ping", third, { once: true });
  const dispatch = () => {
    calls = [];
    try {
      target.dispatchEvent(new Event("ping"));
    } catch (error) {
      calls.push("threw " + error.name);
    }
    return calls.join(",");
  };
  firstDispatch = dispatch();
  secondDispatch = dispatch();
};

export const checkWithoutRemoval = () => {
  tested = true;
  removesSecond = false;
  const target = new EventTarget();
  let calls = [];
  target.addEventListener("ping", () => calls.push("first"));
  target.addEventListener("ping", () => calls.push("second"));
  target.addEventListener("ping", () => calls.push("third"), { once: true });
  target.dispatchEvent(new Event("ping"));
  firstDispatch = calls.join(",");
  calls = [];
  target.dispatchEvent(new Event("ping"));
  secondDispatch = calls.join(",");
};

export const holds = () =>
  !tested || (removesSecond
    ? firstDispatch === "first,third" && secondDispatch === "first"
    : firstDispatch === "first,second,third" && secondDispatch === "first,second");
