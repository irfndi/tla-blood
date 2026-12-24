import { OffsetDateTime, TemporalQueries, ZoneOffset } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const directQuery = () => {
  const meeting = OffsetDateTime.of(2024, 1, 4, 9, 0, 0, 0, ZoneOffset.ofHoursMinutes(5, 30));
  tested = true;
  result = String(TemporalQueries.offset().queryFrom(meeting));
  expected = "+05:30";
};

export const dateTimeQuery = () => {
  const meeting = OffsetDateTime.of(2024, 1, 4, 9, 0, 0, 0, ZoneOffset.ofHoursMinutes(5, 30));
  tested = true;
  result = String(meeting.query(TemporalQueries.offset()));
  expected = "+05:30";
};

export const meetingOffset = () => !tested || result === expected;
