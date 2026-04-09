--
-- Simple logging functions with color
--

local RED = '\27[31m'
local GREEN = '\27[32m'
local BLUE = '\27[34m'
local RESET = '\27[0m'

local function info(...)
    local msg = string.format(...)
    io.write('[' .. GREEN .. 'INFO ' .. RESET .. '] ' .. msg .. '\n')
end

local function error(...)
    local msg = string.format(...)
    io.write('[' .. RED .. 'ERROR' .. RESET .. '] ' .. msg .. '\n')
end

local function warn(...)
    local msg = string.format(...)
    io.write('[' .. RED .. 'WARN ' .. RESET .. '] ' .. msg .. '\n')
end

local function debug(...)
    local msg = string.format(...)
    io.write('[' .. BLUE .. 'DEBUG' .. RESET .. '] ' .. msg .. '\n')
end

local M = {}
M.info = info
M.error = error
M.warn = warn
M.debug = debug
return M
