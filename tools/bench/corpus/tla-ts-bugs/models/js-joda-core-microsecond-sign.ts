import { ChronoField, DateTimeFormatterBuilder, LocalTime, SignStyle } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const noon = () => {
  tested = true;
  result = new DateTimeFormatterBuilder().appendValue(ChronoField.MICRO_OF_DAY, 10, 11, SignStyle.EXCEEDS_PAD).toFormatter().format(LocalTime.of(12, 0));
  expected = "+43200000000";
};

export const oneAM = () => {
  tested = true;
  result = new DateTimeFormatterBuilder().appendValue(ChronoField.MICRO_OF_DAY, 10, 11, SignStyle.EXCEEDS_PAD).toFormatter().format(LocalTime.of(1, 0));
  expected = "3600000000";
};

export const signMatchesWidth = () => !tested || result === expected;
