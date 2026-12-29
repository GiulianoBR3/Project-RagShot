local module = {}

local trackings = {}


local CORRECTION_GAIN = 4
local MAX_CORRECTION = 0.5

function module.Track(tool,attachment)
    table.insert(trackings,{
        task.spawn(function()
            local correction = Vector3.zero
            while tool do
                local dt = task.wait()
                
            end
        end)
    }
)
end

return module