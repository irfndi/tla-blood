import { take } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const queueTickets = () => {
  const tickets: Iterable<number> = {
    [Symbol.iterator]() {
      const ids = [12, 15, 18];
      let i = 0;
      return {
        next() {
          return i < ids.length ? { value: ids[i++] } : { done: true, value: undefined };
        }
      };
    }
  };
  tested = true;
  result = JSON.stringify(Array.from(take(2, tickets)));
  expected = "[12,15]";
};

export const arrayTickets = () => {
  tested = true;
  result = JSON.stringify(Array.from(take(2, [12, 15, 18])));
  expected = "[12,15]";
};

export const firstTwoTickets = () => !tested || result === expected;
