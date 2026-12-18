/**
 * Harness isolado e determinístico para testes unitários de libs/gbr_js
 * em Node.js sem dependências npm externas.
 */

const MANAGED_KEYS = [
  "window",
  "document",
  "Element",
  "KeyboardEvent",
  "Storage",
  "localStorage",
  "sessionStorage",
  "history",
  "location",
  "navigator",
  "matchMedia",
  "alert",
  "prompt",
  "open",
  "scrollTo",
  "requestAnimationFrame",
  "cancelAnimationFrame",
  "innerHeight",
  "innerWidth",
  "outerHeight",
  "outerWidth",
  "screenX",
  "screenY",
  "screenTop",
  "screenLeft",
  "scrollX",
  "scrollY",
  "close",
  "closed",
  "focus",
  "addEventListener",
  "showDirectoryPicker",
  "showOpenFilePicker",
  "showSaveFilePicker",
];

let savedDescriptors = null;
let state = {};

class FakeDomTokenList {
  constructor(initial = []) {
    this._tokens = new Set(initial);
  }
  add(...tokens) {
    for (const t of tokens) this._tokens.add(t);
  }
  remove(...tokens) {
    for (const t of tokens) this._tokens.delete(t);
  }
  contains(token) {
    return this._tokens.has(token);
  }
  toggle(token, force) {
    if (force === true) {
      this._tokens.add(token);
      return true;
    }
    if (force === false) {
      this._tokens.delete(token);
      return false;
    }
    if (this._tokens.has(token)) {
      this._tokens.delete(token);
      return false;
    }
    this._tokens.add(token);
    return true;
  }
  replace(fromToken, toToken) {
    if (!this._tokens.has(fromToken)) return false;
    this._tokens.delete(fromToken);
    this._tokens.add(toToken);
    return true;
  }
}

class FakeElement {
  constructor(tagName = "div") {
    this.tagName = tagName.toLowerCase();
    this.attributes = new Map();
    this.dataset = {};
    this.classList = new FakeDomTokenList();
    this.children = [];
    this.parent = null;
    this.innerHTML = "";
    this.innerText = "";
    this.textContent = "";
    this.value = null;
    this.checked = false;
    this.selectionStart = null;
    this.selectionEnd = null;
    this.scrollHeight = 500;
    this.scrollWidth = 300;
    this.scrollTop = 0;
    this.scrollLeft = 0;
    this.focused = false;
    this.scrolledIntoView = false;
    this.listeners = new Map();
    this.adjacentCalls = [];
    this._fullscreenFails = false;
  }
  get id() {
    return this.attributes.get("id") ?? "";
  }
  set id(v) {
    this.attributes.set("id", v);
  }
  get nextElementSibling() {
    if (!this.parent) return null;
    const idx = this.parent.children.indexOf(this);
    return idx >= 0 && idx + 1 < this.parent.children.length
      ? this.parent.children[idx + 1]
      : null;
  }
  getAttribute(name) {
    return this.attributes.has(name) ? this.attributes.get(name) : null;
  }
  setAttribute(name, value) {
    this.attributes.set(name, String(value));
  }
  addEventListener(type, listener) {
    if (!this.listeners.has(type)) this.listeners.set(type, new Set());
    this.listeners.get(type).add(listener);
  }
  removeEventListener(type, listener) {
    this.listeners.get(type)?.delete(listener);
  }
  dispatch(type, evt) {
    for (const fn of this.listeners.get(type) ?? []) {
      fn(evt);
    }
  }
  appendChild(child) {
    child.parent = this;
    this.children.push(child);
    return child;
  }
  remove() {
    if (!this.parent) return;
    this.parent.children = this.parent.children.filter((c) => c !== this);
    this.parent = null;
  }
  contains(other) {
    if (this === other) return true;
    return this.children.some((c) => c.contains(other));
  }
  matches(selector) {
    if (selector.startsWith("#")) {
      return this.id === selector.slice(1);
    }
    if (selector.startsWith(".")) {
      return this.classList.contains(selector.slice(1));
    }
    return this.tagName === selector.toLowerCase();
  }
  closest(selector) {
    let cur = this;
    while (cur) {
      if (cur.matches(selector)) return cur;
      cur = cur.parent;
    }
    return null;
  }
  insertAdjacentElement(position, element) {
    this.adjacentCalls.push({ kind: "element", position, element });
    return element;
  }
  insertAdjacentHTML(position, html) {
    this.adjacentCalls.push({ kind: "html", position, html });
  }
  insertAdjacentText(position, text) {
    this.adjacentCalls.push({ kind: "text", position, text });
  }
  async requestFullscreen() {
    if (this._fullscreenFails) {
      throw new Error("Fullscreen denied");
    }
    state.document.fullscreenElement = this;
  }
  scrollIntoView(_opts) {
    this.scrolledIntoView = true;
  }
  focus() {
    this.focused = true;
  }
  blur() {
    this.focused = false;
  }
  setSelectionRange(start, end) {
    this.selectionStart = start;
    this.selectionEnd = end;
  }
}

class FakeStorage {
  constructor() {
    this._map = new Map();
    this.shouldThrow = false;
  }
  get length() {
    return this._map.size;
  }
  key(index) {
    const keys = Array.from(this._map.keys());
    return index >= 0 && index < keys.length ? keys[index] : null;
  }
  getItem(k) {
    return this._map.has(k) ? this._map.get(k) : null;
  }
  setItem(k, v) {
    if (this.shouldThrow) throw new Error("QuotaExceededError");
    this._map.set(String(k), String(v));
  }
  removeItem(k) {
    if (this.shouldThrow) throw new Error("RemoveError");
    this._map.delete(String(k));
  }
  clear() {
    if (this.shouldThrow) throw new Error("ClearError");
    this._map.clear();
  }
}

class FakeKeyboardEvent extends globalThis.Event {
  constructor(type, opts = {}) {
    super(type);
    this.altKey = Boolean(opts.altKey);
    this.code = opts.code ?? "";
    this.ctrlKey = Boolean(opts.ctrlKey);
    this.isComposing = Boolean(opts.isComposing);
    this.key = opts.key ?? "";
    this.metaKey = Boolean(opts.metaKey);
    this.shiftKey = Boolean(opts.shiftKey);
  }
}

class FakeWritableFileStream {
  constructor(fileHandle) {
    this._fileHandle = fileHandle;
    this.closed = false;
    this._chunks = [];
  }
  async write(data) {
    if (this.closed) throw new Error("Stream closed");
    this._chunks.push(new Uint8Array(data));
  }
  async close() {
    this.closed = true;
    const total = this._chunks.reduce((acc, c) => acc + c.length, 0);
    const merged = new Uint8Array(total);
    let offset = 0;
    for (const chunk of this._chunks) {
      merged.set(chunk, offset);
      offset += chunk.length;
    }
    this._fileHandle._bytes = merged;
  }
}

class FakeFileHandle {
  constructor(name, bytes = new Uint8Array()) {
    this.kind = "file";
    this.name = name;
    this._bytes = bytes;
  }
  async getFile() {
    return new File([this._bytes], this.name);
  }
  async createWritable() {
    return new FakeWritableFileStream(this);
  }
}

class FakeDirectoryHandle {
  constructor(name) {
    this.kind = "directory";
    this.name = name;
    this._entries = new Map();
  }
  async getDirectoryHandle(name, opts = {}) {
    const existing = this._entries.get(name);
    if (existing && existing.kind === "directory") return existing;
    if (opts.create) {
      const dir = new FakeDirectoryHandle(name);
      this._entries.set(name, dir);
      return dir;
    }
    throw new Error(`Directory not found: ${name}`);
  }
  async getFileHandle(name, opts = {}) {
    const existing = this._entries.get(name);
    if (existing && existing.kind === "file") return existing;
    if (opts.create) {
      const file = new FakeFileHandle(name);
      this._entries.set(name, file);
      return file;
    }
    throw new Error(`File not found: ${name}`);
  }
  async removeEntry(name, _opts = {}) {
    if (!this._entries.has(name)) {
      throw new Error(`Entry not found: ${name}`);
    }
    this._entries.delete(name);
  }
  async *values() {
    for (const entry of this._entries.values()) {
      yield entry;
    }
  }
}

function collectAll(root) {
  const out = [root];
  for (const child of root.children) {
    out.push(...collectAll(child));
  }
  return out;
}

function createFakeDocument() {
  const html = new FakeElement("html");
  const body = new FakeElement("body");
  html.appendChild(body);
  const doc = {
    documentElement: html,
    body,
    title: "Initial Title",
    readyState: "complete",
    hidden: false,
    visibilityState: "visible",
    fullscreenElement: null,
    _exitFullscreenFails: false,
    _listeners: new Map(),
    createElement(tag) {
      return new FakeElement(tag);
    },
    createTextNode(text) {
      const node = new FakeElement("#text");
      node.textContent = text;
      return node;
    },
    querySelector(sel) {
      return collectAll(html).find((el) => el.matches(sel)) ?? null;
    },
    querySelectorAll(sel) {
      return collectAll(html).filter((el) => el.matches(sel));
    },
    getElementById(id) {
      return collectAll(html).find((el) => el.id === id) ?? null;
    },
    getElementsByTagName(tag) {
      return collectAll(html).filter(
        (el) => el.tagName === tag.toLowerCase(),
      );
    },
    addEventListener(type, listener) {
      if (!doc._listeners.has(type)) doc._listeners.set(type, new Set());
      doc._listeners.get(type).add(listener);
    },
    dispatch(type, evt) {
      for (const fn of doc._listeners.get(type) ?? []) fn(evt);
    },
    async exitFullscreen() {
      if (doc._exitFullscreenFails) throw new Error("Exit fullscreen failed");
      doc.fullscreenElement = null;
    },
  };
  return doc;
}

function defineGlobal(key, value) {
  Object.defineProperty(globalThis, key, {
    value,
    configurable: true,
    writable: true,
  });
}

export function installDom() {
  if (!savedDescriptors) {
    savedDescriptors = new Map();
    for (const key of MANAGED_KEYS) {
      savedDescriptors.set(
        key,
        Object.getOwnPropertyDescriptor(globalThis, key),
      );
    }
  }

  const doc = createFakeDocument();
  const localStorage = new FakeStorage();
  const sessionStorage = new FakeStorage();
  const windowListeners = new Map();
  const historyLog = [];
  let rafSeq = 1;
  const rafCallbacks = new Map();

  state = {
    document: doc,
    localStorage,
    sessionStorage,
    windowListeners,
    historyLog,
    lastAlert: null,
    promptValue: "default-answer",
    matchMediaResult: false,
    popupBlocked: false,
    lastScroll: [0, 0],
    locationHref: "https://example.test/",
    locationReloads: 0,
    windowClosed: false,
    windowFocused: false,
    rafCallbacks,
    wakeLockFails: false,
    geoMode: "ok",
    geoPayload: null,
    geoError: null,
    pickerDir: new FakeDirectoryHandle("root"),
    pickerFiles: [new FakeFileHandle("picked.txt")],
    pickerSaveFile: new FakeFileHandle("saved.txt"),
    pickerFails: false,
  };

  defineGlobal("window", globalThis);
  defineGlobal("document", doc);
  defineGlobal("Element", FakeElement);
  defineGlobal("KeyboardEvent", FakeKeyboardEvent);
  defineGlobal("Storage", FakeStorage);
  defineGlobal("localStorage", localStorage);
  defineGlobal("sessionStorage", sessionStorage);
  defineGlobal("history", {
    pushState(_s, _t, url) {
      historyLog.push({ op: "push", url });
    },
    replaceState(_s, _t, url) {
      historyLog.push({ op: "replace", url });
    },
  });
  defineGlobal("location", {
    get href() {
      return state.locationHref;
    },
    set href(v) {
      state.locationHref = v;
    },
    reload() {
      state.locationReloads += 1;
    },
  });
  defineGlobal("navigator", {
    userAgent: "Mozilla/5.0 (TestRunner) Firefox/120.0",
    wakeLock: {
      async request(type) {
        if (state.wakeLockFails) throw new Error("WakeLock denied");
        return { type, released: false };
      },
    },
    geolocation: {
      getCurrentPosition(success, error) {
        if (state.geoMode === "ok") {
          success(state.geoPayload);
        } else {
          error(state.geoError);
        }
      },
    },
  });
  defineGlobal("matchMedia", (_q) => ({ matches: state.matchMediaResult }));
  defineGlobal("alert", (msg) => {
    state.lastAlert = msg;
  });
  defineGlobal("prompt", (_msg, _def) => state.promptValue);
  defineGlobal("open", (url, target, features) => {
    if (state.popupBlocked) return null;
    return { url, target, features, closed: false, close() { this.closed = true; } };
  });
  defineGlobal("scrollTo", (x, y) => {
    state.lastScroll = [x, y];
  });
  defineGlobal("requestAnimationFrame", (cb) => {
    const id = rafSeq++;
    rafCallbacks.set(id, cb);
    return id;
  });
  defineGlobal("cancelAnimationFrame", (id) => {
    rafCallbacks.delete(id);
  });
  defineGlobal("innerHeight", 768);
  defineGlobal("innerWidth", 1024);
  defineGlobal("outerHeight", 800);
  defineGlobal("outerWidth", 1280);
  defineGlobal("screenX", 10);
  defineGlobal("screenY", 20);
  defineGlobal("screenTop", 25);
  defineGlobal("screenLeft", 15);
  defineGlobal("scrollX", 30);
  defineGlobal("scrollY", 40);
  defineGlobal("close", () => {
    state.windowClosed = true;
  });
  defineGlobal("closed", false);
  defineGlobal("focus", () => {
    state.windowFocused = true;
  });
  defineGlobal("addEventListener", (type, listener) => {
    if (!windowListeners.has(type)) windowListeners.set(type, new Set());
    windowListeners.get(type).add(listener);
  });
  defineGlobal("showDirectoryPicker", async () => {
    if (state.pickerFails) throw new Error("Picker cancelled");
    return state.pickerDir;
  });
  defineGlobal("showOpenFilePicker", async () => {
    if (state.pickerFails) throw new Error("Open cancelled");
    return state.pickerFiles;
  });
  defineGlobal("showSaveFilePicker", async () => {
    if (state.pickerFails) throw new Error("Save cancelled");
    return state.pickerSaveFile;
  });
}

export function restoreDom() {
  if (!savedDescriptors) return;
  for (const [key, desc] of savedDescriptors.entries()) {
    if (desc) {
      Object.defineProperty(globalThis, key, desc);
    } else {
      delete globalThis[key];
    }
  }
  savedDescriptors = null;
}

// --- Test helper utilities ---

export function setUserAgent(ua) {
  globalThis.navigator.userAgent = ua;
}

export function setWindowMissing() {
  delete globalThis.window;
}

export function setMatchMedia(matches) {
  state.matchMediaResult = matches;
}

export function setPromptValue(value) {
  state.promptValue = value;
}

export function setPromptNull() {
  state.promptValue = null;
}

export function setPopupBlocked(blocked) {
  state.popupBlocked = blocked;
}

export function setWakeLockFails(fails) {
  state.wakeLockFails = fails;
}

export function setStorageThrows(which, shouldThrow) {
  if (which === "local") state.localStorage.shouldThrow = shouldThrow;
  if (which === "session") state.sessionStorage.shouldThrow = shouldThrow;
}

export function removeStorage(which) {
  defineGlobal(which === "local" ? "localStorage" : "sessionStorage", undefined);
}

export function removeHistory() {
  defineGlobal("history", undefined);
}

export function removeLocation() {
  defineGlobal("location", undefined);
}

export function getHistoryCount() {
  return state.historyLog.length;
}

export function getLastHistoryUrl() {
  const last = state.historyLog[state.historyLog.length - 1];
  return last ? last.url : "";
}

export function getLocationHref() {
  return state.locationHref;
}

export function getLocationReloads() {
  return state.locationReloads;
}

export function getLastAlert() {
  return state.lastAlert ?? "";
}

export function getLastScroll() {
  return state.lastScroll;
}

export function isWindowClosed() {
  return state.windowClosed;
}

export function isWindowFocused() {
  return state.windowFocused;
}

export function triggerWindowEvent(type) {
  const evt = new globalThis.Event(type);
  for (const fn of state.windowListeners.get(type) ?? []) fn(evt);
}

export function triggerDocumentEvent(type) {
  const evt = new globalThis.Event(type);
  state.document.dispatch(type, evt);
}

export function triggerElementEvent(el, type) {
  const evt = new globalThis.Event(type);
  el.dispatch(type, evt);
}

export function triggerRaf(id, timestamp) {
  const cb = state.rafCallbacks.get(id);
  if (cb) cb(timestamp);
}

export function hasRaf(id) {
  return state.rafCallbacks.has(id);
}

export function setDataset(el, key, value) {
  el.dataset[key] = value;
}

export function setChecked(el, checked) {
  el.checked = checked;
}

export function isFocused(el) {
  return el.focused;
}

export function isScrolledIntoView(el) {
  return el.scrolledIntoView;
}

export function getInnerHtml(el) {
  return el.innerHTML;
}

export function getTextContent(el) {
  return el.textContent;
}

export function getAdjacentCount(el) {
  return el.adjacentCalls.length;
}

export function getLastAdjacentKind(el) {
  const last = el.adjacentCalls[el.adjacentCalls.length - 1];
  return last ? last.kind : "";
}

export function getLastAdjacentPosition(el) {
  const last = el.adjacentCalls[el.adjacentCalls.length - 1];
  return last ? last.position : "";
}

export function setElementFullscreenFails(el, fails) {
  el._fullscreenFails = fails;
}

export function setDocumentExitFullscreenFails(fails) {
  state.document._exitFullscreenFails = fails;
}

export function classListContains(tokenList, token) {
  return tokenList.contains(token);
}

export function makeNativeEvent(type) {
  const evt = new globalThis.Event(type, { cancelable: true });
  Object.defineProperty(evt, "target", { value: { id: "target-node" } });
  Object.defineProperty(evt, "currentTarget", { value: { id: "current-node" } });
  return evt;
}

export function isDefaultPrevented(evt) {
  return evt.defaultPrevented;
}

export function makeKeyboardEvent(key, code, alt, ctrl, meta, shift, composing) {
  return new globalThis.KeyboardEvent("keydown", {
    key,
    code,
    altKey: alt,
    ctrlKey: ctrl,
    metaKey: meta,
    shiftKey: shift,
    isComposing: composing,
  });
}

export function setGeolocationPayload(payload) {
  state.geoMode = "ok";
  state.geoPayload = payload;
}

export function setGeolocationError(err) {
  state.geoMode = "error";
  state.geoError = err;
}

export function removeGeolocation() {
  globalThis.navigator.geolocation = undefined;
}

export function makeGeoPosition(
  lat,
  lon,
  alt,
  acc,
  altAcc,
  heading,
  speed,
  ts,
) {
  return {
    timestamp: ts,
    coords: {
      latitude: lat,
      longitude: lon,
      altitude: alt,
      accuracy: acc,
      altitudeAccuracy: altAcc,
      heading,
      speed,
    },
  };
}

export function makeGeoPositionNullOptionals(lat, lon, acc, ts) {
  return {
    timestamp: ts,
    coords: {
      latitude: lat,
      longitude: lon,
      altitude: null,
      accuracy: acc,
      altitudeAccuracy: null,
      heading: null,
      speed: null,
    },
  };
}

export function makeCoreApp() {
  return {
    greet(req) {
      return `hello ${req.name}`;
    },
    ping() {
      return "pong";
    },
    zero() {
      return 0;
    },
    empty() {
      return undefined;
    },
    fail() {
      throw new Error("sync boom");
    },
    async asyncGreet(req) {
      return `async ${req.name}`;
    },
    async asyncFail() {
      throw new Error("async boom");
    },
  };
}

export function setProp(obj, key, value) {
  obj[key] = value;
  return obj;
}

export function throwSync(msg) {
  throw new Error(msg);
}

export function rejectAsync(msg) {
  return Promise.reject(new Error(msg));
}

export function jsNull() {
  return null;
}

export function makeNameReq(name) {
  return { name };
}

export function setPickerFails(fails) {
  state.pickerFails = fails;
}

export function makeCounter() {
  let count = 0;
  return {
    inc() {
      count += 1;
      return count;
    },
    get() {
      return count;
    },
  };
}

export function counterInc(counter) {
  return counter.inc();
}

export function counterGet(counter) {
  return counter.get();
}

export function waitMs(ms) {
  return new Promise((resolve) => globalThis.setTimeout(resolve, ms));
}
