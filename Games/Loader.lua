--// Xperiment Hub Public Loader
--// Tiny public loader. Full script comes from Cloudflare.

local WORKER_URL = "https://xperimenthub.marbaaly.workers.dev/loader"

local source
local ok, err = pcall(function()
	source = game:HttpGet(WORKER_URL .. "?v=" .. tostring(os.time()))
end)

if not ok then
	warn("[Xperiment Hub Loader] HttpGet failed:", err)
	return
end

if not source or source == "" then
	warn("[Xperiment Hub Loader] Backend returned empty source.")
	return
end

local fn, compileErr = loadstring(source)

if not fn then
	warn("[Xperiment Hub Loader] Backend did not return valid Lua.")
	warn("[Xperiment Hub Loader] Compile error:", compileErr)
	warn("[Xperiment Hub Loader] First 300 chars:", string.sub(tostring(source), 1, 300))
	return
end

local runOk, runErr = pcall(fn)

if not runOk then
	warn("[Xperiment Hub Loader] Script runtime error:", runErr)
end
