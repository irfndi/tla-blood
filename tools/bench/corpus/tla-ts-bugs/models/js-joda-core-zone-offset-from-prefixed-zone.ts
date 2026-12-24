import { LocalDateTime, TemporalQueries, ZoneId, ZoneOffset } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const prefixedZone = () => {
  const zone = ZoneId.ofOffset("GMT", ZoneOffset.ofHours(-7));
  const meeting = LocalDateTime.of(2026, 6, 1, 9, 30).atZone(zone);
  result = ZoneOffset.from(meeting).id();
  expected = meeting.query(TemporalQueries.offset()).id();
  tested = true;
};

export const plainOffset = () => {
  const meeting = LocalDateTime.of(2026, 6, 1, 9, 30).atZone(ZoneOffset.ofHours(-7));
  result = ZoneOffset.from(meeting).id();
  expected = meeting.query(TemporalQueries.offset()).id();
  tested = true;
};

export const sameOffset = () => !tested || result === expected;
