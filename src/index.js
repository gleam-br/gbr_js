/**
 * @packageDocumentation
 * @module index
 *
 * 🎃 Gleam javascript library
 *
 * This file is used to build github workflow
 */

// CORE
import * as core from "./gbr/js/core.gleam";
import * as global from "./gbr/js/global.gleam";

// DOM
import * as document from "./gbr/js/document.gleam";
import * as element from "./gbr/js/element.gleam";
import * as event from "./gbr/js/event.gleam";
import * as history from "./gbr/js/history.gleam";
import * as location from "./gbr/js/location.gleam";
import * as storage from "./gbr/js/storage.gleam";
import * as token_list from "./gbr/js/token_list.gleam";

// UTIL
import * as broadcast_channel from "./gbr/js/broadcast_channel.gleam";
import * as clipboard from "./gbr/js/clipboard.gleam";
import * as date from "./gbr/js/date.gleam";
import * as env from "./gbr/js/env.gleam";
import * as file from "./gbr/js/file.gleam";
import * as file_system from "./gbr/js/file_system.gleam";
import * as fn from "./gbr/js/function.gleam";
import * as geolocation from "./gbr/js/geolocation.gleam";
import * as navigator from "./gbr/js/navigator.gleam";
import * as url_search_params from "./gbr/js/url_search_params.gleam";
import * as web_locks from "./gbr/js/web_locks.gleam";

// MODULE
import * as darkmode from "./gbr/js/darkmode.gleam";

export const Core = core;
export const Global = global;

export const Document = document;
export const Element = element;
export const Event = event;
export const History = history;
export const Location = location;
export const Storage = storage;
export const TokenList = token_list;

export const BroadcastChannel = broadcast_channel;
export const Clipboard = clipboard;
export const Date = date;
export const Env = env;
export const File = file;
export const FileSystem = file_system;
export const Fn = fn;
export const Geolocation = geolocation;
export const Navigator = navigator;
export const UrlSearchParams = url_search_params;
export const WebLocks = web_locks;

export const Darkmode = darkmode;
