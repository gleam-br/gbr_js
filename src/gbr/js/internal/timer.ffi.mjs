
const cacheTimerID = {};

export function setTimeout(timerID, delay, callback) {
  clearTimeout(timerID);
  const timerIDRef = globalThis.setTimeout(() => {
    delete cacheTimerID[timerID];
    callback();
  }, delay);
  cacheTimerID[timerID] = timerIDRef;
}

export function clearTimeout(timerID) {
  if (timerID in cacheTimerID) {
    globalThis.clearTimeout(cacheTimerID[timerID]);
    delete cacheTimerID[timerID];
  }
}

export function hasTimer(timerID) {
  return Object.prototype.hasOwnProperty.call(cacheTimerID, timerID);
}
