import PubSub from "./package/src/pubsub.js";

let tested = false;
let testedEntering = false;
let calls = "";
let enterPublished = false;
let enteringPublished = false;
let expected = "";

const publishAfterRemoval = (topic: string) => {
  PubSub.clearAllSubscriptions();
  const received = [];
  PubSub.subscribe("enter", (topic) => received.push(topic));
  PubSub.subscribe("entering", (topic) => received.push(topic));
  PubSub.unsubscribe(topic);
  enterPublished = PubSub.publishSync("enter", 1);
  enteringPublished = PubSub.publishSync("entering", 2);
  calls = received.join(",");
};

export const check = () => {
  if (tested) return;
  tested = true;
  expected = "entering";
  publishAfterRemoval("enter");
};

export const removeEntering = () => {
  if (testedEntering) return;
  testedEntering = true;
  expected = "enter";
  publishAfterRemoval("entering");
};

export const holds = () => (!tested && !testedEntering) ||
  (calls === expected && enterPublished === (expected === "enter") && enteringPublished === (expected === "entering"));
