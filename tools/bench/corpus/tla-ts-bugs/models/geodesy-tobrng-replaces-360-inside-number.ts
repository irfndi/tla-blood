import Dms from "./package/dms.js";

let tested = false;
let wanted = "";
let bearing = "";

export const formatBearingWithDigits360 = () => {
  tested = true;
  wanted = "100.3600";
  bearing = Dms.toBrng(100.36).slice(0, -1);
};

export const formatOtherBearing = () => {
  tested = true;
  wanted = "100.2500";
  bearing = Dms.toBrng(100.25).slice(0, -1);
};

export const keepsBearingDigits = () => !tested || bearing === wanted;