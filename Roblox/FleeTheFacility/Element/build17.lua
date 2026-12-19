local ts=game:GetService("TweenService")
local plrs=game:GetService("Players")
local rs=game:GetService("ReplicatedStorage")
local runs=game:GetService("RunService")
local cs=game:GetService("CollectionService")
local lplr=plrs.LocalPlayer
local lib=loadstring(game:HttpGet('https://raw.githubusercontent.com/Lunaetheris/sankxCheats/refs/heads/main/Roblox/UIs/Element.lua'))()
local init=lib.init()
local win=init.window("Flee The Fuckility","X")
local esp=win.tab("ESP")
local aut=win.tab("Automation")
local act=win.tab("Action")
local humtab=win.tab("Humanoid")
local vis=win.tab("Visuals")
local cre=win.tab("Credits")

local exec="Unidentified Executor"
pcall(function()
	exec=identifyexecutor()
end)
local re=rs.RemoteEvent

local plrstats={
    "TempPlayerStatsModule","SavedPlayerStatsModule"
}
local credits={
    "UI: "..lib.nver,
    "Creator: Lunaetheris",
    "Mental Support: Horaq",
    "Executor: "..exec,
}

function getPlr(id)
	if typeof(id)=="number"then
		for _, playr in plrs:GetPlayers() do
			if playr.UserId==id then return playr end
		end
    elseif typeof(id)=="string"then
        return plrs:FindFirstChild(id)	
	end
end

function getChar(plr)
	if typeof(plr)=="string" or typeof(plr)=="number"then
		local playr=getPlr(plr)
        if playr then
        	return playr.Character
        end
    elseif typeof(plr)=="Instance"then
        if plr:IsA("Player")then
        	return plr.Character	
        end
	end
end
function gettpsm(player)
	if typeof(player)=="Instance" then
		if player:IsA("Player")then
			return player:FindFirstChild("TempPlayerStatsModule")
		end
    elseif typeof(player)=="string"then
        local playr=getPlr(player)	
        if playr then
        	return playr:FindFirstChild("TempPlayerStatsModule")
        end
	end
end
function getspsm(player)
	if typeof(player)=="Instance" then
		if player:IsA("Player")then
			return player:FindFirstChild("SavedPlayerStatsModule")
		end
    elseif typeof(player)=="string"then
        local playr=getPlr(player)	
        if playr then
        	return playr:FindFirstChild("SavedPlayerStatsModule")
        end
	end
end
function tween(a,b,c)task.spawn(function()ts:Create(a,b,c):Play()end)end

local debug=false
function trydebug()
    if not debug then
    local debugwin=init.window("debug","RightShift")
for _, splr in plrs:GetPlayers() do
	for _, stat1 in plrstats do
	local i1=splr:FindFirstChild(stat1)
    if i1 then
    	local v1=debugwin.tab(stat1..": "..splr.Name)
    	for _, i2 in i1:GetChildren() do
    		local label=v1.label(i2.Name..": "..tostring(i2.Value))
            local ogclr=label.instance.BackgroundColor3
            i2:GetPropertyChangedSignal("Value"):Connect(function()
            	label.instance.Text=i2.Name..": "..tostring(i2.Value)
                label.instance.BackgroundColor3=Color3.new(.5,.5,.5)
                label.instance.TextWrapped=true
                tween(label.instance,TweenInfo.new(.5,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut),{BackgroundColor3=ogclr})
            end)
    	end
        task.wait(.05)
    end
end
end
debug=true
end
end

function pchighlightcolor(high,color)
    if color == Color3.fromRGB(40,127,71) then
        task.spawn(function()
            high.FillColor = Color3.new(0,1,0)
            local TWINFPCESP = TweenInfo.new(5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
            tween(high,TWINFPCESP,{FillTransparency=1})
            task.wait(TWINFPCESP.Time/2)
            tween(high,TWINFPCESP,{OutlineTransparency=1})
            task.wait(TWINFPCESP.Time+(TWINFPCESP.Time/2))
            high.Enabled = false
        end)
    else
        high.FillColor = color
    end
end
function exithighlightcolor(high,rot)
    if rot.Y ~= 0 then
        high.FillColor = Color3.new(1,0,0)
    end
end
function hidingspothighlight()
    local a=Instance.new("Highlight")
    a.FillColor=Color3.new(1,.5,.5)
    return a
end
local pcesplights={}
local exitlights={}
local hidingspotlights={}
local hammeron
local hammerlight
local esps={
    computer={
        func=function()
        	for i, v in workspace:GetDescendants() do
                if v:IsA("Model") and v.Name == "ComputerTable" then
                    task.spawn(function()
                    	local lighttoret={}
                        local light = Instance.new("Highlight",v)
                        lighttoret.instance=light
                        task.wait(.25)
                        local screen = v:FindFirstChild("Screen")
                        if screen then
                            pchighlightcolor(light,screen.Color)
                            lighttoret.cn=screen:GetPropertyChangedSignal("Color"):Connect(function()
                                pchighlightcolor(light,screen.Color)
                            end)
                        end
                        table.insert(pcesplights,lighttoret)
                    end)
                end 
            end
            local cn=workspace.DescendantAdded:Connect(function(ins)
                if ins:IsA("Model") and ins.Name == "ComputerTable" then
                    task.spawn(function()
                    	local lighttoret={}
                        local light = Instance.new("Highlight",ins)
                        lighttoret.instance=light
                        task.wait(.25)
                        local screen = ins:FindFirstChild("Screen")
                        if screen then
                            pchighlightcolor(light,screen.Color)
                            lighttoret.cn=screen:GetPropertyChangedSignal("Color"):Connect(function()
                                pchighlightcolor(light,screen.Color)
                            end)
                        end
                        table.insert(pcesplights,lighttoret)
                    end)
                end 
            end)
            return cn
        end,
        thread=nil,
        cleanup=function()
        	for _, ldata in pcesplights do
        		local ins=ldata["instance"]
                local cn=ldata["cn"]
                if typeof(ins)=="Instance"then ins:Destroy()end
                if typeof(cn)=="RBXScriptConnection"then cn:Disconnect()end
        	end
            table.clear(pcesplights)
        end,
    },
    exit={
        func=function()
        	for i, v in workspace:GetDescendants() do
                if v:IsA("Model") and v.Name == "ExitDoor" then
                    task.spawn(function()
                        local light = Instance.new("Highlight",v)
                        table.insert(exitlights,light)
                        light.FillColor = Color3.new(1,1,0)
                    end)
                end 
            end
            local cn=workspace.DescendantAdded:Connect(function(ins)
                if ins:IsA("Model") and ins.Name == "ExitDoor" then
                    task.spawn(function()
                        local light = Instance.new("Highlight",ins)
                        table.insert(exitlights,light)
                        light.FillColor = Color3.new(1,1,0)
                    end)
                end 
            end)
            return cn
        end,
        thread=nil,
        cleanup=function()
        	for _, instance in exitlights do
        		instance:Destroy()
        	end
            table.clear(exitlights)
        end,
    },
    beast={
        func=function()
        	for i, v in workspace:GetDescendants() do
                if v:IsA("Model") and v.Name == "Hammer" then
                	if v.Parent:FindFirstChild("Humanoid")then
                		task.spawn(function()
                            local light = Instance.new("Highlight",v.Parent)
                            hammerlight=light
                            light.FillColor = Color3.new(1,0.5,0)
                            v.Destroying:Connect(function()
                                light:Destroy()
                            end)
                        end)
                	end 
                end 
            end
            local cn=workspace.DescendantAdded:Connect(function(ins)
                if ins:IsA("Model") and ins.Name == "Hammer" then
                    if ins.Parent:FindFirstChild("Humanoid")then
                		task.spawn(function()
                            local light = Instance.new("Highlight",ins.Parent)
                            hammerlight=light
                            light.FillColor = Color3.new(1,0.5,0)
                            ins.Destroying:Connect(function()
                                light:Destroy()
                            end)
                        end)
                	end
                end 
            end)
            return cn
        end,
        thread=nil,
        cleanup=function()
        	if typeof(hammerlight)=="Instance"then
        		hammerlight:Destroy()
                hammerlight=nil
        	end
        end,
    },
    hidingspots={
        func=function()
        	for _, model in cs:GetTagged("LOCKER") do
                local hl=hidingspothighlight()
                hl.Parent=model
                table.insert(hidingspotlights, {model=model,instance=hl})
            end

            for _, model in cs:GetTagged("MUST_CRAWL") do
                local hl=hidingspothighlight()
                hl.Parent=model
                table.insert(hidingspotlights, {model=model,instance=hl})
            end
            local cn=workspace.DescendantAdded:Connect(function(ins)
                local taggs=cs:GetTags(ins)
                if table.find(taggs, "LOCKER") or table.find(taggs, "MUST_CRAWL") then
                    local hl=hidingspothighlight()
                    hl.Parent=model
                    table.insert(hidingspotlights, {model=model,instance=hl})
                end
            end)
            return cn
        end,
        thread=nil,
        cleanup=function()
        	for _, tab in hidingspotlights do
        	    tab.instance:Destroy()
        	end
            table.clear(hidingspotlights)
        end,
    },
}

local auts={
    SelfReviveOnCapture={
        func=function()
        	local tpsm=gettpsm(lplr)
            if tpsm then
            	if tpsm.Captured.Value==true then
        			local char=getChar(lplr)
                    if char then
                    	char.Humanoid.Health=0
                    end
            	end
            	return tpsm.Captured:GetPropertyChangedSignal("Value"):Connect(function()
            		if tpsm.Captured.Value==true then
            			local char=getChar(lplr)
                        if char then
                        	char.Humanoid.Health=0
                        end
            		end
            	end)
            end
        end,
        thread=nil,
        cleanup=function()
        	
        end,
    },
    ComputerPuzzle={
        func=function()
        	local tpsm=gettpsm(lplr)
            if tpsm then
            	if tpsm.TimingGoalPosition.Value>0 then
        			while tpsm.TimingGoalPosition.Value~=0 do
            			re:FireServer("SetPlayerMinigameResult", true)
                        runs.RenderStepped:Wait()
            		end
            	end
            	return tpsm.TimingGoalPosition:GetPropertyChangedSignal("Value"):Connect(function()
            		if tpsm.TimingGoalPosition.Value>0 then
            			while tpsm.TimingGoalPosition.Value~=0 do
            				re:FireServer("SetPlayerMinigameResult", true)
                            runs.RenderStepped:Wait()
            			end
            		end
            	end)
            end
        end,
        thread=nil,
        cleanup=function()
        	
        end,
    }
}

local viss={
    FOVChangeOnRespawn={
        func=function()
        	return lplr.CharacterAdded:Connect(function(char)
        		local hum=char:WaitForChild("Humanoid")
                workspace.CurrentCamera.CameraType=Enum.CameraType.Custom
                workspace.CurrentCamera.CameraSubject=hum
        		workspace.CurrentCamera.FieldOfView=85
        		tween(workspace.CurrentCamera,TweenInfo.new(.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{FieldOfView=70})
        	end)
        end,
        thread=nil,
        cleanup=function()
        	
        end,
    }
}

local acts={
    ResetCharacter=function()
    	local char=getChar(lplr)
        if char then
            char.Humanoid.Health=0
        end
    end,
}
local hums={
    speed={
        _type="inputbox",
        default="default",
        changed=function(value)
            if value=="default"then
                local tpsm=gettpsm(lplr)
                local isbeast=tpsm.IsBeast
                local sped=if isbeast.Value then 17 else 16
                local char=getChar(lplr)
                if char then
                    char.Humanoid.WalkSpeed=sped
                end
            else
                local vin=tonumber(value)
                if vin then
                    local char=getChar(lplr)
                    if char then
                        char.Humanoid.WalkSpeed=vin
                    end
                end
            end
        end,
    },
}

function toggleESPthreadfor(type_)
	local cesp=esps[type_]
    if cesp then
    	if typeof(cesp.thread)~="RBXScriptConnection"then
    		cesp.thread=cesp.func()
            return true
        else
        	cesp.thread:Disconnect()
            cesp.thread=nil
            local s,e=pcall(cesp.cleanup)
            if not s then
            	warn("=== FLEE THE FUCKILITY ERROR ===")
                warn(tostring(e))
            end
            return false
    	end
    end
end

function toggleAUTthreadfor(type_)
	local cesp=auts[type_]
    if cesp then
    	if typeof(cesp.thread)~="RBXScriptConnection"then
    		cesp.thread=cesp.func()
            return true
        else
        	cesp.thread:Disconnect()
            cesp.thread=nil
            local s,e=pcall(cesp.cleanup)
            if not s then
            	warn("=== FLEE THE FUCKILITY ERROR ===")
                warn(tostring(e))
            end
            return false
    	end
    end
end

function toggleVISthreadfor(type_)
	local cesp=viss[type_]
    if cesp then
    	if typeof(cesp.thread)~="RBXScriptConnection"then
    		cesp.thread=cesp.func()
            return true
        else
        	cesp.thread:Disconnect()
            cesp.thread=nil
            local s,e=pcall(cesp.cleanup)
            if not s then
            	warn("=== FLEE THE FUCKILITY ERROR ===")
                warn(tostring(e))
            end
            return false
    	end
    end
end

for toggle, _ in esps do
	local button = esp.toggle(toggle)
    button.changed:connect(function(stat)
    	local state=toggleESPthreadfor(toggle)
    end)
    task.wait(.05)
end

for toggle, _ in auts do
	local button = aut.toggle(toggle)
    button.changed:connect(function(stat)
    	local state=toggleAUTthreadfor(toggle)
    end)
    task.wait(.05)
end

for toggle, _ in viss do
	local button = vis.toggle(toggle)
    button.changed:connect(function(stat)
    	local state=toggleVISthreadfor(toggle)
    end)
    task.wait(.05)
end

for but, func in acts do
	act.button(but).clicked:Connect(function()pcall(func)end)
end

for name, data in hums do
    if data._type=="inputbox"then
        local elm=humtab[data._type](name,data.default)
        elm.changed:connect(data.changed)
    end
end

for _, credit in credits do
	cre.label(credit)
    task.wait(.05)
end
cre.button("debug window").clicked:Connect(trydebug)

