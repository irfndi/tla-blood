import { RRule, RRuleSet, datetime } from "./module.js";

const HostDate = Date;

class FixedClockDate extends HostDate {
  constructor(value?: number | string | Date) {
    if (value === undefined) super(HostDate.UTC(2012, 0, 1));
    else super(value);
  }
}

Object.defineProperty(globalThis, "Date", {
  value: FixedClockDate,
  configurable: true,
  writable: true,
});

let tested = false;
let occurrences = 0;

const countWithExdate = (queryFirst: boolean) => {
  const set = new RRuleSet();
  set.rrule(new RRule({ freq: RRule.MONTHLY, count: 5, dtstart: datetime(2012, 2, 1, 10, 30) }));
  if (queryFirst) set.all();
  set.exdate(datetime(2012, 3, 1, 10, 30));
  return set.all().length;
};

export const checkExdateAfterQuery = () => {
  tested = true;
  occurrences = countWithExdate(true);
};

export const checkExdateBeforeQuery = () => {
  tested = true;
  occurrences = countWithExdate(false);
};

export const exdateIsExcluded = () => !tested || occurrences === 4;