import { OpticalFlow } from "./module.js";
import { intBuffer, GRAY8 } from "@thi.ng/pixel";

let tested = false;
let result = "";
let expected = "";

export const doubleGain = () => {
  tested = true;
  const start = intBuffer(6, 5, GRAY8);
  const end = intBuffer(6, 5, GRAY8);
  start.data[14] = 255;
  end.data[13] = 255;
  const flow = new OpticalFlow(start, { displace: 1, displaceStep: 1, windowSize: 1, windowStep: 1, threshold: -1, smooth: 1, amp: 2 });
  result = String(flow.update(end).data[0]);
  expected = "2";
};

export const unitGain = () => {
  tested = true;
  const start = intBuffer(6, 5, GRAY8);
  const end = intBuffer(6, 5, GRAY8);
  start.data[14] = 255;
  end.data[13] = 255;
  const flow = new OpticalFlow(start, { displace: 1, displaceStep: 1, windowSize: 1, windowStep: 1, threshold: -1, smooth: 1, amp: 1 });
  result = String(flow.update(end).data[0]);
  expected = "1";
};

export const horizontalResponseScales = () => !tested || result === expected;
