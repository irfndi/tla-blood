import locale from "./package/components/i18n/languages/lt_LT.ts";
import { transCompatFormat } from "./package/components/date-picker/lib/util.ts";

let tested = false;
let result = "";
let expected = "";

export const pickerTime = () => {
  tested = true;
  result = transCompatFormat(locale.DatePicker.lang.dateTimeFormat);
  expected = "yyyy-MM-dd HH:mm:ss";
};

export const calendarTime = () => {
  tested = true;
  result = transCompatFormat(locale.Calendar.lang.dateTimeFormat);
  expected = "yyyy-MM-dd HH:mm:ss";
};

export const pickerDate = () => {
  tested = true;
  result = transCompatFormat(locale.DatePicker.lang.dateFormat);
  expected = "yyyy-MM-dd";
};

export const timeFieldsUseClockTokens = () => !tested || result === expected;
