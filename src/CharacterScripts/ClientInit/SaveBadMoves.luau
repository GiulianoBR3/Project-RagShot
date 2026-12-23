local RunService = game:GetService("RunService")
local module = {}

function module.main(char)
    local PrevPositions = {}
    local BadMoves = 10
    RunService.RenderStepped:Connect(function()
        for _,v in char:GetChildren() do
            if not v:IsA("BasePart") then continue end
            if PrevPositions[v.Name] then
                local OldPos = PrevPositions[v.Name].Position
                local newPos = v.Position

                if (OldPos - newPos).Magnitude > 10 then
                    if char:GetAttribute("MvFast") then 
                        PrevPositions[v.Name].Position = newPos
                        continue 
                    end
                    v:PivotTo(CFrame.new(OldPos)*v.CFrame.Rotation)
                    for _,v in char:GetDescendants() do
                        if not v:IsA("BasePart") then continue end
                        v.AssemblyLinearVelocity = Vector3.new()
                    end
                    
                    BadMoves -= 1
                else
                    PrevPositions[v.Name].Position = newPos
                end
            else
                PrevPositions[v.Name] = {Position = v.Position, Obj = v}
            end
        end
        for i,v in PrevPositions do
            if not v.Obj or v.Obj.Parent ~= char then
                PrevPositions[i] = nil
            end
        end
    end)
    while task.wait(1) do
        if BadMoves <= 0 then
            char:FindFirstChildOfClass("Humanoid").Health = 0
        end
        BadMoves = math.clamp(BadMoves+1, 0,10)
    end
end


return module