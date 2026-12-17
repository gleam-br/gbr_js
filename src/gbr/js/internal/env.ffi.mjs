/**
 * FFI para leitura de variaveis de ambiente (Vite `import.meta.env` e Node).
 */
import { newOk, newError } from "./util_ffi.mjs";

export function getEnv(key) {
  try {
    if (
      typeof import.meta !== "undefined" &&
      import.meta.env &&
      import.meta.env[key] !== undefined &&
      import.meta.env[key] !== null
    ) {
      return newOk(String(import.meta.env[key]));
    }
  } catch {
    // Fallback to process.env below.
  }
  const procEnv = globalThis?.process?.env;
  if (procEnv && procEnv[key] !== undefined && procEnv[key] !== null) {
    return newOk(String(procEnv[key]));
  }
  return newError(undefined);
}
