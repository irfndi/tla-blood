import { format } from "./package/pkgs/core/src/format/index.ts";
import { zhTW } from "./package/pkgs/core/src/locale/zh-TW/index.ts";

let tested = false;
let quarterNames = "";
let expected = "";

const toCodePoints = (value: string) => {
  let result = "";
  for (let index = 0; index < value.length; index++) {
    result += (index === 0 ? "" : " ") + value.charCodeAt(index).toString(16);
  }
  return result;
};

const readQuarters = (pattern: string, labels: string) => {
  expected = labels;
  tested = true;
  const first = format(new Date(Date.UTC(2023, 0, 15, 12)), pattern, { locale: zhTW });
  const fourth = format(new Date(Date.UTC(2023, 9, 15, 12)), pattern, { locale: zhTW });
  quarterNames = toCodePoints(first) + " / " + toCodePoints(fourth);
};

export const formatQuarters = () =>
  readQuarters("QQQQ", "7b2c 4e00 5b63 5ea6 / 7b2c 56db 5b63 5ea6");

export const formatNarrowQuarters = () => readQuarters("QQQQQ", "31 / 34");

export const namesQuarters = () => !tested || quarterNames === expected;
