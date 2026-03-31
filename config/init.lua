local wezterm = require('wezterm')

local Config = {}

function Config:init()
    local o = {}
    setmetatable(o, self)
    self.__index = self
    o.options = {}
    return o
end

function Config:append(new_options)
    for k, v in pairs(new_options) do
        if self.options[k] ~= nil then
            -- 合并表
            if type(v) == 'table' then
                for k2, v2 in pairs(v) do
                    self.options[k][k2] = v2
                end
            else
                self.options[k] = v
            end
        else
            self.options[k] = v
        end
    end
    return self
end

return Config
