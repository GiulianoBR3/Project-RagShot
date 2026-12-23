local module = {}

local trackings = {}

function module.Track(tool,attachment)
    table.insert(trackings,{
        task.spawn(function()
            while tool do
                local dt = task.wait()
                
            end
        end)
    }
)
end

return module