import locale from "./module.js";
import dayjs from "dayjs";

const codes = (text: string) => text.split("").map(char => char.charCodeAt(0)).join(",");

let result = "";
let expected = "";

export const tuesday = () => {
  result = codes(dayjs("2024-01-02").locale(locale).format("dddd"));
  expected = codes("செவ்வாய்க்கிழமை");
};

export const shortTuesday = () => {
  result = codes(dayjs("2024-01-02").locale(locale).format("ddd"));
  expected = codes("செவ்வாய்");
};

export const tuesdaySpelling = () => result === expected;
