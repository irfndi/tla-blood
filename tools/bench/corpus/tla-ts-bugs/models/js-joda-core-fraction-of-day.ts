import { ChronoField, DateTimeFormatterBuilder, LocalTime } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const lateEvening = () => {
  tested = true;
  result = new DateTimeFormatterBuilder().appendFraction(ChronoField.NANO_OF_DAY, 2, 2, true).toFormatter().format(LocalTime.of(22, 48));
  expected = ".95";
};

export const midday = () => {
  tested = true;
  result = new DateTimeFormatterBuilder().appendFraction(ChronoField.NANO_OF_DAY, 2, 2, true).toFormatter().format(LocalTime.of(12, 0));
  expected = ".50";
};

export const fractionMatchesElapsedMinutes = () => !tested || result === expected;
