import { rrulestr } from "./module.js";

let tested = false;
let dates = "";

const expand = (rule: string) => {
  tested = true;
  dates = rrulestr("DTSTART:20210104T090000Z\nRRULE:" + rule)
    .all((_date, index) => index < 8)
    .map((date) => date.toISOString())
    .join(" ");
};

export const checkSetPositions = () => expand("FREQ=WEEKLY;BYDAY=MO,WE;BYSETPOS=1,-2;COUNT=4");

export const checkSinglePosition = () => expand("FREQ=WEEKLY;BYDAY=MO,WE;BYSETPOS=1;COUNT=4");

export const returnsEachInstanceOnce = () =>
  !tested || dates === "2021-01-04T09:00:00.000Z 2021-01-11T09:00:00.000Z 2021-01-18T09:00:00.000Z 2021-01-25T09:00:00.000Z";