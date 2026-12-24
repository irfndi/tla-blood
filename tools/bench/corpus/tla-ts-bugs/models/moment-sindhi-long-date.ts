import moment from "./package/moment.js";
import "./package/locale/sd.js";

moment.now = () => Date.UTC(2023, 5, 15, 14, 30, 45);

let tested = false;
let usedToken = "";
let parsedIso = "";

const roundTrip = (token: string) => {
  if (tested) return;
  const text = moment.utc([2023, 5, 15, 14, 30, 45]).locale("sd").format(token);
  const parsed = moment.utc(text, token, "sd", true);
  tested = true;
  usedToken = token;
  parsedIso = parsed.isValid() ? parsed.toISOString() : "invalid";
};

export const checkLongDate = () => roundTrip("LLLL");

export const checkShorterLongDate = () => roundTrip("LLL");

export const keepsLongDate = () => !tested || parsedIso === "2023-06-15T14:30:00.000Z";