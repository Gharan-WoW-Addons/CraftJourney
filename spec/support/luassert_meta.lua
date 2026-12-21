---@meta

-- Type definitions for the Lua language server (LuaLS), not code: busted never runs it
-- and the game never loads it.
-- The luassert definitions bundled with LuaLS say the expected error of has_error is a
-- string, but luassert also compares tables, field by field. Without this, every
-- `assert.has_error(fn, { code = ... })` is flagged with param-type-mismatch.

---@class luassert.internal
local internal = {}

---@param callback function
---@param error? string|table
function internal.has_error(callback, error) end
