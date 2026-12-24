import locale from "./package/components/i18n/languages/bn_BD.ts";
import { transCompatFormat } from "./package/components/date-picker/lib/util.ts";

let tested = false;
let result = "";
let expected = "";

export const pickerDate = () => {
  tested = true;
  result = transCompatFormat(locale.DatePicker.lang.dateFormat);
  expected = "d/M/yyyy";
};

export const calendarDate = () => {
  tested = true;
  result = transCompatFormat(locale.Calendar.lang.dateFormat);
  expected = "d/M/yyyy";
};

export const pickerTime = () => {
  tested = true;
  result = transCompatFormat(locale.DatePicker.lang.dateTimeFormat);
  expected = "d/M/yyyy HH:mm:ss";
};

export const datesPutDayFirst = () => !tested || result === expected;
