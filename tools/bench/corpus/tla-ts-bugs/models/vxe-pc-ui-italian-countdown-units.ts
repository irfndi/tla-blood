import it from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const monthDayMinute = () => {
  tested = true;
  result = it.vxe.countdown.formats.MM + " / " + it.vxe.countdown.formats.dd + " / " + it.vxe.countdown.formats.mm;
  expected = "mese / giorno / minuto";
};

export const yearHourSecond = () => {
  tested = true;
  result = it.vxe.countdown.formats.yyyy + " / " + it.vxe.countdown.formats.HH + " / " + it.vxe.countdown.formats.ss;
  expected = "Anno / ora / Secondo";
};

export const labelsMatchUnits = () => !tested || result === expected;
