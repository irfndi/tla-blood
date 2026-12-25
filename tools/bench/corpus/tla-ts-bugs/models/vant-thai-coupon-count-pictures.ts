import locale from "./package/packages/vant/src/locale/lang/th-TH.ts";

function labelCodes(label: string) {
  let codes = "";
  for (let i = 0; i < label.length; i++) {
    if (i > 0) codes += ",";
    codes += String(label.charCodeAt(i));
  }
  return codes;
}

let tested = false;
let result = "";
let expected = "";

export const twoCoupons = () => {
  tested = true;
  result = labelCodes(locale.vanCouponCell.count(2));
  expected = labelCodes("มีคูปอง 2 ใบ");
};

export const emptyList = () => {
  tested = true;
  result = labelCodes(locale.noCoupon);
  expected = labelCodes("ไม่มีคูปอง");
};

export const labelCountsCoupons = () => !tested || result === expected;
