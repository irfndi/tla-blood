import compare from "./package/packages/collection-compare/index.mjs";

let tested = false;
let isEqual = false;

export const check = () => {
  tested = true;
  isEqual = compare(new Date(1), new Date(2));
};

export const checkSecondsApart = () => {
  tested = true;
  isEqual = compare(new Date(1000), new Date(2000));
};

export const checkCalendarDays = () => {
  class CalendarDay {
    iso: string;
    constructor(iso: string) { this.iso = iso; }
    get [Symbol.toStringTag]() { return "Date"; }
    toString() { return this.iso; }
  }

  tested = true;
  try {
    isEqual = compare(new CalendarDay("2025-04-01"), new CalendarDay("2025-04-02"));
  } catch {
    // Throwing also fails to distinguish the two days.
    isEqual = true;
  }
};

export const holds = () => !tested || !isEqual;
