import { formatDistance } from "./module.js";

let tested = false;
let result = "";
let expected = "";

export const upcomingMeeting = () => {
  tested = true;
  result = formatDistance("aboutXHours", 2, { addSuffix: true, comparison: 1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "2970,3009,2990,3006,2992,3021,32,50,32,2990,2979,3007,32,2984,3015,2992,2980,3021,2980,3007,2994,3021";
};

export const previousMeeting = () => {
  tested = true;
  result = formatDistance("aboutXHours", 2, { addSuffix: true, comparison: -1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "2970,3009,2990,3006,2992,3021,32,50,32,2990,2979,3007,32,2984,3015,2992,2980,3021,2980,3007,2993,3021,2965,3009,32,2990,3009,2985,3021,2986,3009";
};

export const meetingInOneHour = () => {
  tested = true;
  result = formatDistance("aboutXHours", 1, { addSuffix: true, comparison: 1 }).split("").map((letter) => letter.charCodeAt(0)).join(",");
  expected = "2970,3009,2990,3006,2992,3021,32,49,32,2990,2979,3007,32,2984,3015,2992,2980,3021,2980,3007,2994,3021";
};

export const hourDirectionMatches = () => !tested || result === expected;
