local gui=game:GetService("CoreGui") or game:GetService("Players").LocalPlayer.PlayerGui
local ts=game:GetService("TweenService")
local uis=game:GetService("UserInputService")
local versionn="0.1.8.3 Beta" -- this comment is for update log, ignore

local lib={}
lib.nver="Element "..versionn
local m3e = {}
local function clamp(n, min, max)
	return math.clamp(n, min, max)
end
local function rotatehue(hue, degrees)
	return (hue + degrees / 360) % 1
end
function tween(a,b,c)task.spawn(function()ts:Create(a,b,c):Play()end)end
function m3e.fromsource(source: Color3, variant: string?)
	variant = variant or "tonalspot"

	local h, s, v = source:ToHSV()

	local primarys = clamp(s * 1.05, 0.35, 0.85)
	local primaryv = clamp(v, 0.55, 0.95)

	local secondarys, tertiarys, neutrals, neutralvars
	local tertiaryoffset = 60

	if variant == "expressive" then
		tertiaryoffset = 120
		secondarys  = primarys * 0.45
		tertiarys   = primarys * 0.70
		neutrals    = 0.04
		neutralvars = 0.09
	elseif variant == "vibrant" then
		secondarys  = primarys * 0.65
		tertiarys   = primarys * 0.80
		neutrals    = 0.05
		neutralvars = 0.12
	elseif variant == "neutral" then
		primarys    = clamp(primarys * 0.35, 0.08, 0.25)
		secondarys  = primarys * 0.6
		tertiarys   = primarys * 0.7
		neutrals    = 0.03
		neutralvars = 0.07
	else -- tonalspot (default)
		secondarys  = primarys * 0.38
		tertiarys   = primarys * 0.55
		neutrals    = 0.04
		neutralvars = 0.10
	end

	return {
		primary        = Color3.fromHSV(h, primarys, primaryv),
		secondary      = Color3.fromHSV(h, clamp(secondarys, 0.12, 0.55), clamp(primaryv * 0.92, 0.45, 0.90)),
		tertiary       = Color3.fromHSV(rotatehue(h, tertiaryoffset), clamp(tertiarys, 0.25, 0.75), clamp(primaryv * 0.95, 0.50, 0.92)),
		neutral        = Color3.fromHSV(h, neutrals, clamp(primaryv * 0.85, 0.40, 0.88)),
		neutralvariant = Color3.fromHSV(h, neutralvars, clamp(primaryv * 0.82, 0.38, 0.86)),
	}
end

function m3e.makescheme(source: Color3, isdark: boolean?, variant: string?)
	isdark = isdark or false
	local keys = m3e.fromsource(source, variant)

	local vars = {}

	if isdark then
		vars.primary              = keys.primary:Lerp(Color3.new(1,1,1), 0.25)
		vars.onprimary            = Color3.fromRGB(28, 27, 31)
		vars.primarycontainer     = keys.primary:Lerp(Color3.new(0,0,0), 0.55)
		vars.onprimarycontainer   = keys.primary:Lerp(Color3.new(1,1,1), 0.85)

		vars.secondary            = keys.secondary:Lerp(Color3.new(1,1,1), 0.30)
		vars.onsecondary          = Color3.fromRGB(28, 27, 31)
		vars.secondarycontainer   = keys.secondary:Lerp(Color3.new(0,0,0), 0.50)
		vars.onsecondarycontainer = keys.secondary:Lerp(Color3.new(1,1,1), 0.80)

		vars.tertiary             = keys.tertiary:Lerp(Color3.new(1,1,1), 0.28)
		vars.ontertiary           = Color3.fromRGB(28, 27, 31)
		vars.tertiarycontainer    = keys.tertiary:Lerp(Color3.new(0,0,0), 0.52)
		vars.ontertiarycontainer  = keys.tertiary:Lerp(Color3.new(1,1,1), 0.82)

		vars.surface              = Color3.fromRGB(18, 18, 22)
		vars.onsurface            = Color3.fromRGB(230, 225, 230)
		vars.onsurfacevariant     = Color3.fromRGB(180, 175, 185)

		vars.surfacecontainerlowest  = Color3.fromRGB(12, 12, 16)
		vars.surfacecontainerlow     = Color3.fromRGB(22, 22, 26)
		vars.surfacecontainer        = Color3.fromRGB(28, 27, 32)
		vars.surfacecontainerhigh    = Color3.fromRGB(35, 34, 40)
		vars.surfacecontainerhighest = Color3.fromRGB(42, 41, 48)

		vars.surfacedim           = Color3.fromRGB(16, 16, 20)
		vars.surfacebright        = Color3.fromRGB(45, 44, 50)

		vars.outline              = Color3.fromRGB(120, 115, 125)
		vars.outlinevariant       = Color3.fromRGB(70, 68, 75)
		vars.shadow               = Color3.new(0, 0, 0)
		vars.scrim                = Color3.new(0, 0, 0)
		vars.inversesurface       = Color3.fromRGB(230, 225, 230)
		vars.inverseonsurface     = Color3.fromRGB(45, 44, 50)
		vars.inverseprimary       = keys.primary:Lerp(Color3.new(0,0,0), 0.25)

		vars.error                = Color3.fromRGB(242, 184, 181)
		vars.onerror              = Color3.fromRGB(96, 20, 16)
		vars.errorcontainer       = Color3.fromRGB(140, 29, 24)
		vars.onerrorcontainer     = Color3.fromRGB(249, 222, 220)
	else
		vars.primary              = keys.primary
		vars.onprimary            = Color3.new(1, 1, 1)
		vars.primarycontainer     = keys.primary:Lerp(Color3.new(1,1,1), 0.78)
		vars.onprimarycontainer   = keys.primary:Lerp(Color3.new(0,0,0), 0.65)

		vars.secondary            = keys.secondary
		vars.onsecondary          = Color3.new(1, 1, 1)
		vars.secondarycontainer   = keys.secondary:Lerp(Color3.new(1,1,1), 0.80)
		vars.onsecondarycontainer = keys.secondary:Lerp(Color3.new(0,0,0), 0.60)

		vars.tertiary             = keys.tertiary
		vars.ontertiary           = Color3.new(1, 1, 1)
		vars.tertiarycontainer    = keys.tertiary:Lerp(Color3.new(1,1,1), 0.78)
		vars.ontertiarycontainer  = keys.tertiary:Lerp(Color3.new(0,0,0), 0.62)

		vars.surface              = Color3.fromRGB(255, 251, 255)
		vars.onsurface            = Color3.fromRGB(28, 27, 31)
		vars.onsurfacevariant     = Color3.fromRGB(75, 70, 80)

		vars.surfacecontainerlowest  = Color3.fromRGB(255, 255, 255)
		vars.surfacecontainerlow     = Color3.fromRGB(250, 246, 252)
		vars.surfacecontainer        = Color3.fromRGB(245, 240, 247)
		vars.surfacecontainerhigh    = Color3.fromRGB(238, 232, 242)
		vars.surfacecontainerhighest = Color3.fromRGB(230, 224, 235)

		vars.surfacedim           = Color3.fromRGB(220, 215, 225)
		vars.surfacebright        = Color3.fromRGB(255, 251, 255)

		vars.outline              = Color3.fromRGB(120, 115, 125)
		vars.outlinevariant       = Color3.fromRGB(195, 190, 200)
		vars.shadow               = Color3.new(0, 0, 0)
		vars.scrim                = Color3.new(0, 0, 0)
		vars.inversesurface       = Color3.fromRGB(45, 44, 50)
		vars.inverseonsurface     = Color3.fromRGB(230, 225, 230)
		vars.inverseprimary       = keys.primary:Lerp(Color3.new(1,1,1), 0.25)

		vars.error                = Color3.fromRGB(179, 38, 30)
		vars.onerror              = Color3.new(1, 1, 1)
		vars.errorcontainer       = Color3.fromRGB(249, 222, 220)
		vars.onerrorcontainer     = Color3.fromRGB(65, 14, 11)
	end
	vars.key = keys
	return vars
end

function m3e.get(source: Color3, isdark: boolean?, variant: string?)
	return m3e.makescheme(source, isdark, variant)
end

function propexists(a,b)
	return pcall(function()local _=a[b]end)
end

function cornertab(type_,ins)
	if type_=="top"then
		if typeof(ins)=="Instance" and ins.ClassName=="UICorner" then
			ins.CornerRadius=UDim.new(0,0)
			ins.TopLeftRadius=UDim.new(0,15)
			ins.TopRightRadius=UDim.new(0,15)
			ins.BottomLeftRadius=UDim.new(0,5)
			ins.BottomRightRadius=UDim.new(0,5)
		else
			local s=Instance.new("UICorner")
			s.Name="corner"
			s.CornerRadius=UDim.new(0,0)
			s.TopLeftRadius=UDim.new(0,15)
			s.TopRightRadius=UDim.new(0,15)
			s.BottomLeftRadius=UDim.new(0,5)
			s.BottomRightRadius=UDim.new(0,5)
			return s
		end
	elseif type_=="mid"then
		if typeof(ins)=="Instance" and ins.ClassName=="UICorner" then
			ins.CornerRadius=UDim.new(0,0)
			ins.TopLeftRadius=UDim.new(0,5)
			ins.TopRightRadius=UDim.new(0,5)
			ins.BottomLeftRadius=UDim.new(0,5)
			ins.BottomRightRadius=UDim.new(0,5)
		else
			local s=Instance.new("UICorner")
			s.Name="corner"
			s.CornerRadius=UDim.new(0,5)
			return s
		end
	elseif type_=="bot"then
		if typeof(ins)=="Instance" and ins.ClassName=="UICorner" then
			ins.CornerRadius=UDim.new(0,0)
			ins.TopLeftRadius=UDim.new(0,5)
			ins.TopRightRadius=UDim.new(0,5)
			ins.BottomLeftRadius=UDim.new(0,15)
			ins.BottomRightRadius=UDim.new(0,15)
		else
			local s=Instance.new("UICorner")
			s.Name="corner"
			s.CornerRadius=UDim.new(0,0)
			s.TopLeftRadius=UDim.new(0,5)
			s.TopRightRadius=UDim.new(0,5)
			s.BottomLeftRadius=UDim.new(0,15)
			s.BottomRightRadius=UDim.new(0,15)
			return s
		end
	end
end

function simplehighlight(act)
	if typeof(act)=="Instance"then
		local shl=act:FindFirstChild("simplehighlight")
		if shl then
			task.spawn(function()
				tween(shl,TweenInfo.new(.2,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,true),{Transparency=0})
			end)
		end
	elseif typeof(act)=="Color3"then
		local a=Instance.new("UIStroke")
		a.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
		a.Color=act
		a.Transparency=1
		a.Name="simplehighlight"
		return a
	end
end

function lib.init()
	local toret1={}
	local ui=Instance.new("ScreenGui",gui)
	ui.ResetOnSpawn=false

	function toret1.window(name,shortcut,scl)
		local toret2={}
		local uiclrset=if typeof(scl)=="Color3"then m3e.makescheme(scl,true) else m3e.makescheme(Color3.fromRGB(86, 129, 91),true)
		local window=Instance.new("Frame",ui)
		window.BackgroundColor3=Color3.new(0,0,0)
		window.Size=UDim2.fromScale(1,1)
		window.BackgroundTransparency=.25

		local widgetholder=Instance.new("Frame",ui)
		widgetholder.BackgroundTransparency=1
		widgetholder.Size=UDim2.fromScale(1,1)
		widgetholder.ZIndex=0

		local modalw=Instance.new("TextButton",window)
		modalw.Size=UDim2.new(0,0,0,0)
		modalw.BackgroundTransparency=1
		modalw.Text=""
		modalw.Modal=true

		local wgrad=Instance.new("UIGradient",window)
		wgrad.Transparency=NumberSequence.new(10,0)
		wgrad.Rotation=90

		local amtoftabs={}
		local amtofwidgets={}

		local wlogo=if name then name else "Element "..versionn

		local logo=Instance.new("TextLabel",window)
		logo.Size=UDim2.new(.175,0,0,50)
		logo.BackgroundColor3=uiclrset.primarycontainer
		logo.Position=UDim2.new(.8725,-25,1,-25)
		logo.AnchorPoint=Vector2.new(1,1)
		logo.TextSize=25
		logo.RichText=true
		logo.Text=wlogo
		logo.TextColor3=uiclrset.primary
		cornertab("mid").Parent=logo

		local shortcuttui=Instance.new("TextButton",window)
		shortcuttui.Size=UDim2.new(.125,0,0,50)
		shortcuttui.BackgroundColor3=uiclrset.primarycontainer
		shortcuttui.AnchorPoint=Vector2.new(1,1)
		shortcuttui.Position=UDim2.new(1,-25,1,-25)
		shortcuttui.TextSize=25
		shortcuttui.RichText=true
		shortcuttui.AutoButtonColor=false
		shortcuttui.Text=shortcut
		shortcuttui.TextColor3=uiclrset.primary
		cornertab("mid").Parent=shortcuttui

		local widgetlister=Instance.new("TextButton",window)
		widgetlister.Size=UDim2.fromOffset(50,50)
		widgetlister.Position=UDim2.new(0,25,1,-75)
		widgetlister.AutoButtonColor=false
		widgetlister.BackgroundColor3=uiclrset.primarycontainer
		widgetlister.TextColor3=uiclrset.primary
		widgetlister.Text='<font family="rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json">cube</font>'
		widgetlister.RichText=true
		widgetlister.Visible=false
		widgetlister.TextSize=40
		cornertab("mid").Parent=widgetlister

		local wlysize=50
		local widgetlist=Instance.new("Frame",window)
		local wlposs={open=UDim2.new(0,25,1,-90),close=UDim2.new(0,-251,1,-90)}
		widgetlist.Size=UDim2.fromOffset(250,0)
		widgetlist.Position=wlposs.close
		widgetlist.AnchorPoint=Vector2.new(0,1)
		widgetlist.BackgroundColor3=uiclrset.primarycontainer
		cornertab("mid").Parent=widgetlist

		widgetlister.MouseEnter:Connect(function()
			widgetlister.Text="Widgets"
			tween(widgetlister,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primary,TextColor3=uiclrset.primarycontainer,Size=UDim2.fromOffset(150,50),TextSize=25})
		end)
		widgetlister.MouseLeave:Connect(function()
			widgetlister.Text='<font family="rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json">cube</font>'
			tween(widgetlister,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primarycontainer,TextColor3=uiclrset.primary,Size=UDim2.fromOffset(50,50),TextSize=40})
		end)
		widgetlister.MouseButton1Click:Connect(function()
			if widgetlist.Position==wlposs.open then
				tween(widgetlist,TweenInfo.new(.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=wlposs.close})
			elseif widgetlist.Position==wlposs.close then
				tween(widgetlist,TweenInfo.new(.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=wlposs.open})
			end
		end)

		shortcuttui.MouseEnter:Connect(function()
			shortcuttui.Text="Hide UI"
			tween(shortcuttui,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primary,TextColor3=uiclrset.primarycontainer})
		end)
		shortcuttui.MouseLeave:Connect(function()
			shortcuttui.Text=shortcut
			tween(shortcuttui,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primarycontainer,TextColor3=uiclrset.primary})
		end)
		shortcuttui.MouseButton1Click:Connect(function()
			window.Visible = not window.Visible
		end)

		local function tabFocus(tab)
			for i, v in amtoftabs do
				v=v.instance
				if v==tab then
					if v.ZIndex==0 then 
						v.ZIndex=1
						simplehighlight(v)
						for _, ins in v:GetChildren() do
							if propexists(ins,"ZIndex") then
								ins.ZIndex=1
								simplehighlight(ins)
								if ins.Name=="0"then
									for _, ins2 in ins:GetChildren() do
										if propexists(ins2,"ZIndex") then
											ins2.ZIndex=1
										end
									end
								end
							end
						end
					end
				else
					v.ZIndex=0
					for _, ins in v:GetChildren() do
						if propexists(ins,"ZIndex") then
							ins.ZIndex=0
							if ins.Name=="0"then
								for _, ins2 in ins:GetChildren() do
									if propexists(ins2,"ZIndex") then
										ins2.ZIndex=0
									end
								end
							end
						end
					end
				end
			end
		end

		local function getwidgets(public)
			local a={}
			if public then
				for _, v in amtofwidgets do
					if v.public then
						table.insert(a,v)
					end
				end
			else
				for _, v in amtofwidgets do
					if not v.public then
						table.insert(a,v)
					end
				end
			end
			return a
		end

		local function publictogglewidget(txt,widget)
			--wlposs={open=UDim2.new(0,25,1,-(wlysize+40)),close=UDim2.new(0,-251,1,-(wlysize+40))}
			local toret3={}
			local statee=lib.vpp(false)

			widgetlist.Size+=UDim2.fromOffset(0,wlysize)
			local paddd=5
			local booll=Instance.new("TextButton",widgetlist)
			booll.Size=UDim2.fromOffset(240,42)
			booll.Position=UDim2.fromOffset(5,(#getwidgets(true)-1)*50+paddd)
			booll.BackgroundTransparency=.75
			booll.BackgroundColor3=uiclrset.inverseprimary
			booll.AutoButtonColor=false
			booll.Text=""
			local blabel=Instance.new("TextLabel",booll)
			blabel.BackgroundTransparency=1
			blabel.Text=txt
			blabel.TextSize=16
			blabel.TextColor3=Color3.new(1,1,1)
			blabel.Size=UDim2.fromScale(.7,1)
			blabel.Position=UDim2.fromOffset(5,0)
			blabel.TextXAlignment=Enum.TextXAlignment.Left
			local toggleframe=Instance.new("Frame",booll)
			toggleframe.BackgroundColor3=uiclrset.secondarycontainer
			toggleframe.Size=UDim2.fromScale(.225,.7)
			toggleframe.Position=UDim2.fromScale(.75,.15)
			local toggleball=Instance.new("Frame",toggleframe)
			toggleball.Size=UDim2.fromOffset(toggleframe.AbsoluteSize.Y-10,toggleframe.AbsoluteSize.Y-10)
			toggleball.Position=UDim2.fromOffset(5,5)
			toggleball.BackgroundColor3=uiclrset.secondary
			local togglestroke=Instance.new("UIStroke",toggleframe)
			togglestroke.Color=uiclrset.secondary

			function toret3.set(bool)
				if typeof(bool)=="boolean"then
					statee.value=bool
				else
					statee.value=not statee.value
				end
			end

			local function updateButton(val)
				if val then
					tween(toggleframe,TweenInfo.new(.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.inverseprimary})
					tween(toggleball,TweenInfo.new(.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundColor3=Color3.new(1,1,1),Position=UDim2.fromOffset(toggleframe.AbsoluteSize.X-toggleball.AbsoluteSize.Y-5,5)})
					tween(togglestroke,TweenInfo.new(.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Color=Color3.new(1,1,1),Transparency=.5})
				else
					tween(toggleframe,TweenInfo.new(.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.secondarycontainer})
					tween(toggleball,TweenInfo.new(.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.secondary,Position=UDim2.fromOffset(5,5)})
					tween(togglestroke,TweenInfo.new(.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Color=uiclrset.secondary,Transparency=0})
				end
			end

			statee.changed:connect(function(nvalue)
				task.spawn(updateButton,nvalue)
				widget.Visible=nvalue
			end)

			booll.MouseButton1Click:Connect(function()
				toret3.set()
			end)

			cornertab("mid").Parent=booll
			cornertab("mid").Parent=toggleframe
			cornertab("mid").Parent=toggleball

			return toret3
		end

		local function tabUnfocus(tab)
			tab.ZIndex=0
			for _, ins in tab:GetChildren() do
				if propexists(ins,"ZIndex") then
					ins.ZIndex=0
					if ins.Name=="0"then
						for _, ins2 in ins:GetChildren() do
							if propexists(ins2,"ZIndex") then
								ins2.ZIndex=0
							end
						end
					end
				end
			end
		end

		local sht
		local s,e = pcall(function() sht = Enum.KeyCode[shortcut] end)
		local keybindlistener
		if s and sht then
			keybindlistener=uis.InputBegan:Connect(function(inp,b)
				if b then return end
				if inp.KeyCode==sht then
					window.Visible = not window.Visible
				end
			end)
		end
		
		local function updatetabs()
			for i=1,#amtoftabs do
				amtoftabs[i].instance.Name=tostring(i)
			end
		end
		
		local function updatewidgets()
			for i=1,#amtofwidgets do
				amtofwidgets[i].instance.Name=tostring(i)
			end
		end

		function toret2.tab(name2)
			local toret3={}
			local amtofstuff={}
			local minimized=false

			local tabxs=200
			local tabxp=10

			local tab=Instance.new("Frame",window)
			tab.Size=UDim2.fromOffset(200,45)
			tab.Position=UDim2.fromOffset(150+(#amtoftabs)*(tabxs+tabxp),50)
			tab.BackgroundColor3=uiclrset.inverseprimary
			cornertab("top").Parent=tab
			simplehighlight(uiclrset.secondary).Parent=tab
			local UIDragger=Instance.new("UIDragDetector",tab)
			UIDragger.CursorIcon="rbxasset://textures/cursors/KeyboardMouse/ArrowFarCursor.png"
			UIDragger.ActivatedCursorIcon="rbxasset://textures/cursors/KeyboardMouse/ArrowFarCursor.png"
			UIDragger.DragStart:Connect(function()
				tabFocus(tab)
			end)

			local List=Instance.new("UIListLayout",tab)
			List.SortOrder=Enum.SortOrder.LayoutOrder
			List.Padding=UDim.new(0,5)

			local tframe=Instance.new("Frame",tab)
			tframe.BackgroundTransparency=1
			tframe.Size=UDim2.fromScale(1,1)

			local logo1=Instance.new("TextLabel",tframe)
			logo1.BackgroundTransparency=1
			logo1.Size=UDim2.fromScale(.6,.9)
			logo1.Position=UDim2.fromScale(.05,.5)
			logo1.AnchorPoint=Vector2.new(0,.5)
			logo1.TextColor3=Color3.new(1,1,1)
			logo1.TextSize=12
			logo1.Text=name2 or "tab"
			tframe.Name=tostring(#amtofstuff)

			local minimize=Instance.new("TextButton",tframe)
			minimize.Size=UDim2.fromOffset(30,30)
			minimize.Position=UDim2.fromScale(.95,.5)
			minimize.AnchorPoint=Vector2.new(1,.5)
			minimize.BackgroundColor3=uiclrset.primarycontainer
			minimize.TextColor3=Color3.new(1,1,1)
			minimize.TextScaled=true
			minimize.AutoButtonColor=false
			cornertab("mid").Parent=minimize
			minimize.Text="-"

			minimize.MouseEnter:Connect(function()
				tween(minimize,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.ontertiary})
			end)
			minimize.MouseLeave:Connect(function()
				tween(minimize,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primarycontainer})
			end)
			minimize.MouseButton1Click:Connect(function()
				if minimized then
					task.spawn(function()tween(tab.corner,TweenInfo.new(#amtofstuff*.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BottomLeftRadius=UDim.new(0,5),BottomRightRadius=UDim.new(0,5)})end)
					for i=#amtofstuff,1,-1 do
						tween(tab[tostring(i)].scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1})
						task.wait(.75/15)
					end
					minimized=false
				else
					task.spawn(function()tween(tab.corner,TweenInfo.new(#amtofstuff*.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BottomLeftRadius=UDim.new(0,15),BottomRightRadius=UDim.new(0,15)})end)
					for i=#amtofstuff,1,-1 do
						tween(tab[tostring(i)].scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=0})
						task.wait(.75/15)
					end
					minimized=true
				end
			end)
			
			local function updateelements()
				for i=1, #amtofstuff do
					amtofstuff[i].instance.Name=tostring(i)
				end
				for i=1, #amtofstuff do
					if i~=#amtofstuff then
						local el=tab:FindFirstChild(tostring(i))
						if el then 
							local corner=el:FindFirstChild("corner")
							if corner then
								cornertab("mid",corner) 
							else
								cornertab("mid").Parent=el
							end
						end
					else
						local el=tab:FindFirstChild(tostring(i))
						if el then
							local corner=el:FindFirstChild("corner")
							if corner then
								cornertab("bot",corner) 
							else
								cornertab("bot").Parent=el
							end
						end
					end
				end
			end
			
			table.insert(amtoftabs,{instance=tab,prop=toret3})
			tabFocus(tab)
			updatetabs()
			function toret3.button(name3)
				local toret4={}

				local button=Instance.new("TextButton",tab)
				button.BackgroundColor3=uiclrset.primarycontainer
				button.TextSize=12
				button.Size=UDim2.fromScale(1,1)
				button.Text=name3 or "button"
				button.TextColor3=Color3.new(1,1,1)
				button.Modal=true
				button.ZIndex=tab.ZIndex
				Instance.new("UIScale",button).Name="scale"
				table.insert(amtofstuff,{instance=button,prop=toret4})
				updateelements()
				simplehighlight(uiclrset.secondary).Parent=button
				if minimized then
					button.scale.Scale=0
				else
					button.scale.Scale=0
					tween(button.scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1})
				end
				button.MouseEnter:Connect(function()
					tween(button,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.onsecondary})
				end)
				button.MouseLeave:Connect(function()
					tween(button,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primarycontainer})
				end)
				button.AutoButtonColor=false
				toret4.clicked=button.MouseButton1Click
				toret4.instance=button
				function toret4.remove()
					updateelements()
					table.clear(toret4)
					table.remove(amtofstuff,tonumber(button.Name))
					button:Destroy()
					updateelements()
				end
				return toret4
			end
			function toret3.toggle(name3)
				local toret4={}

				toret4.state=false
				toret4.changed=lib.newevent()
				local button=Instance.new("TextButton",tab)
				button.BackgroundColor3=uiclrset.tertiary
				button.TextSize=12
				button.Size=UDim2.fromScale(1,1)
				button.Text=name3 or "button"
				button.TextColor3=Color3.new(1,1,1)
				button.Modal=true
				button.ZIndex=tab.ZIndex
				Instance.new("UIScale",button).Name="scale"
				table.insert(amtofstuff,{instance=button,prop=toret4})
				updateelements()
				simplehighlight(uiclrset.secondary).Parent=button
				if minimized then
					button.scale.Scale=0
				else
					button.scale.Scale=0
					tween(button.scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1})
				end
				local function updateClr()
					local onoff={["false"]=uiclrset.tertiary,["true"]=uiclrset.tertiarycontainer}
					tween(button,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=onoff[tostring(toret4.state)]})
				end
				button.MouseEnter:Connect(function()
					tween(button,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.ontertiary})
				end)
				button.MouseLeave:Connect(function()
					local onoff={["false"]=uiclrset.tertiary,["true"]=uiclrset.tertiarycontainer}
					tween(button,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=onoff[tostring(toret4.state)]})
				end)
				button.MouseButton1Click:Connect(function()
					if toret4.state then
						toret4.state=false
					else
						toret4.state=true
					end
					toret4.changed:fire(toret4.state)
					updateClr()
				end)
				button.AutoButtonColor=false
				toret4.instance=button
				function toret4.remove()
					updateelements()
					toret4.changed:destroy()
					table.clear(toret4)
					table.remove(amtofstuff,tonumber(button.Name))
					button:Destroy()
					updateelements()
				end
				return toret4
			end
			function toret3.inputbox(name3,default)
				local toret4={}
				local btext=tostring(default) or ""

				toret4.state=false
				toret4.changed=lib.newevent()
				local button=Instance.new("TextBox",tab)
				button.BackgroundColor3=uiclrset.primary
				button.TextSize=12
				button.Size=UDim2.fromScale(1,1)
				button.Text=name3 or "button"
				button.TextColor3=Color3.new(1,1,1)
				button.PlaceholderText=name3.."; "..tostring(btext)
				button.ZIndex=tab.ZIndex
				button.ClearTextOnFocus=false
				Instance.new("UIScale",button).Name="scale"
				table.insert(amtofstuff,{instance=button,prop=toret4})
				updateelements()
				simplehighlight(uiclrset.secondary).Parent=button
				if minimized then
					button.scale.Scale=0
				else
					button.scale.Scale=0
					tween(button.scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1})
				end
				button.Focused:Connect(function()
					button.Text=btext
					tween(button,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.inverseprimary})
				end)
				button.FocusLost:Connect(function()
					local newt=button.Text
					if newt~=btext then
						if #newt==0 then
							btext=tostring(default)
						else
							btext=newt
						end
						toret4.changed:fire(btext)
					end
					button.Text=name3.."; "..btext
					tween(button,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primary})
				end)
				button.Text=name3.."; "..tostring(btext)
				toret4.instance=button
				function toret4.remove()
					updateelements()
					toret4.changed:destroy()
					table.clear(toret4)
					table.remove(amtofstuff,tonumber(button.Name))
					button:Destroy()
					updateelements()
				end
				return toret4
			end
			function toret3.label(text1)
				local toret4={}
				local button=Instance.new("TextLabel",tab)
				button.BackgroundColor3=uiclrset.key.neutralvariant
				button.TextSize=12
				button.ZIndex=tab.ZIndex
				table.insert(amtofstuff,{instance=button,prop=toret4})
				updateelements()
				simplehighlight(uiclrset.secondary).Parent=button
				button.Size=UDim2.fromScale(1,1)
				button.TextColor3=Color3.new(1,1,1)
				button.Text=text1 or "label"
				Instance.new("UIScale",button).Name="scale"
				if minimized then
					button.scale.Scale=0
				else
					button.scale.Scale=0
					tween(button.scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1})
				end
				function toret4.remove()
					updateelements()
					table.clear(toret4)
					table.remove(amtofstuff,tonumber(button.Name))
					button:Destroy()
					updateelements()
				end	
				toret4.instance=button
				return toret4
			end
			
			function toret3.remove()
				updatetabs()
				for i = #amtofstuff, 1, -1 do
					amtofstuff[i].prop.remove()
				end
				table.remove(amtoftabs,tonumber(tab.Name))
				tab:Destroy()
				table.clear(toret3)
				updatetabs()
			end
				
			return toret3
		end

		function toret2.widget(name2,public)
			local toret3={}
			local minimized=false
			public=if typeof(public)=="boolean" and not public then false else true

			local tabxs=350
			local tabxp=10

			local tab=Instance.new("Frame",widgetholder)
			tab.Size=UDim2.fromOffset(tabxs,50)
			tab.Position=UDim2.fromOffset(150+(#amtofwidgets)*(tabxs+tabxp),50)
			tab.BackgroundColor3=uiclrset.inverseprimary
			tab.Visible=false
			cornertab("top").Parent=tab
			simplehighlight(uiclrset.secondary).Parent=tab
			local UIDragger=Instance.new("UIDragDetector",tab)
			UIDragger.CursorIcon="rbxasset://textures/cursors/KeyboardMouse/ArrowFarCursor.png"
			UIDragger.ActivatedCursorIcon="rbxasset://textures/cursors/KeyboardMouse/ArrowFarCursor.png"
			local List=Instance.new("UIListLayout",tab)
			List.SortOrder=Enum.SortOrder.LayoutOrder
			List.Padding=UDim.new(0,5)
			local tframe=Instance.new("Frame",tab)
			tframe.BackgroundTransparency=1
			tframe.Size=UDim2.fromScale(1,1)
			local logo1=Instance.new("TextLabel",tframe)
			logo1.BackgroundTransparency=1
			logo1.Size=UDim2.fromScale(.6,.9)
			logo1.Position=UDim2.fromScale(.05,.5)
			logo1.AnchorPoint=Vector2.new(0,.5)
			logo1.TextColor3=Color3.new(1,1,1)
			logo1.TextSize=12
			logo1.Text=name2 or "tab"
			tframe.Name="0"
			local minimize=Instance.new("TextButton",tframe)
			minimize.Size=UDim2.fromOffset(30,30)
			minimize.Position=UDim2.fromScale(.85,.5)
			minimize.AnchorPoint=Vector2.new(1,.5)
			minimize.BackgroundColor3=uiclrset.primarycontainer
			minimize.TextColor3=Color3.new(1,1,1)
			minimize.TextScaled=true
			minimize.AutoButtonColor=false
			cornertab("mid").Parent=minimize
			minimize.Text="-"

			local whold=Instance.new("Frame",tab)
			whold.BackgroundColor3=uiclrset.key.neutralvariant
			whold.Size=UDim2.fromScale(1,0)
			whold.ZIndex=-1
			cornertab("bot").Parent=whold
			Instance.new("UIScale",whold).Name="scale"

			minimize.MouseEnter:Connect(function()
				tween(minimize,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.ontertiary})
			end)
			minimize.MouseLeave:Connect(function()
				tween(minimize,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primarycontainer})
			end)
			minimize.MouseButton1Click:Connect(function()
				if minimized then
					task.spawn(function()tween(tab.corner,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BottomLeftRadius=UDim.new(0,5),BottomRightRadius=UDim.new(0,5)})end)
					tween(whold.scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1})
					task.wait(.125)
					minimized=false
				else
					task.spawn(function()tween(tab.corner,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BottomLeftRadius=UDim.new(0,15),BottomRightRadius=UDim.new(0,15)})end)
					tween(whold.scale,TweenInfo.new(.125,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=0})
					task.wait(.125)
					minimized=true
				end
			end)

			if public then
				local closeb=Instance.new("TextButton",tframe)
				closeb.Size=UDim2.fromOffset(30,30)
				closeb.Position=UDim2.fromScale(.95,.5)
				closeb.AnchorPoint=Vector2.new(1,.5)
				closeb.BackgroundColor3=uiclrset.primarycontainer
				closeb.TextColor3=Color3.new(1,1,1)
				closeb.TextScaled=true
				closeb.AutoButtonColor=false
				cornertab("mid").Parent=closeb
				closeb.Text="x"
				closeb.MouseEnter:Connect(function()
					tween(closeb,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.ontertiary})
				end)
				closeb.MouseLeave:Connect(function()
					tween(closeb,TweenInfo.new(.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out),{BackgroundColor3=uiclrset.primarycontainer})
				end)
				closeb.MouseButton1Click:Connect(function()
					toret3.setvisibility(false)
				end)	
			end

			tab.ZIndex=-1
			for _, v in tab:GetDescendants() do
				if propexists(v,"ZIndex") then
					v.ZIndex=-1
				end
			end

			table.insert(amtofwidgets,{instance=tab,public=public,prop=toret3})
			updatewidgets()

			local amtofstats={}

			if #getwidgets(true)>0 then
				widgetlister.Visible=true
			end

			if public then
				local a=publictogglewidget(name2,tab)
				toret3.setvisibility=a.set
			else
				toret3.setvisibility=function(a)
					if typeof(a)=="boolean"then
						tab.Visible=a
					else
						tab.Visible=not tab.Visible
					end
				end
			end
			
			local paddd=5
			local function updateelements()
				for i=1,#amtofstats do
					amtofstats[i].instance.Name=tostring(i)
				end
				for i=1,#amtofstats do
					amtofstats[i].instance.Position=UDim2.fromOffset(0,(i-1)*50+paddd)
				end
				whold.Size=UDim2.fromScale(1,#amtofstats)
			end

			function toret3.progressbar(name3,default)
				local toret4={}

				default = default or 0
				whold.Size+=UDim2.fromScale(0,1)
				local holder=Instance.new("Frame",whold)
				holder.BackgroundTransparency=1
				holder.Position=UDim2.fromOffset(0,#amtofstats*50+paddd)
				holder.Size=UDim2.new(1,0,0,tab.AbsoluteSize.Y-7)
				holder.ZIndex=-1
				local bar=Instance.new("Frame",holder)
				bar.BackgroundTransparency=1
				bar.Size=UDim2.fromScale(.95,.32)
				bar.Position=UDim2.fromScale(.5,.9)
				bar.AnchorPoint=Vector2.new(.5,.9)
				local innerbar=Instance.new("Frame",bar)
				innerbar.Size=UDim2.fromScale(0,1)
				innerbar.Position=UDim2.fromScale(0,.5)
				innerbar.AnchorPoint=Vector2.new(0,.5)
				innerbar.BackgroundColor3=uiclrset.tertiary
				local outerbar=Instance.new("Frame",bar)
				outerbar.Size=UDim2.fromScale(0,1)
				outerbar.Position=UDim2.fromScale(1,.5)
				outerbar.AnchorPoint=Vector2.new(1,.5)
				outerbar.BackgroundColor3=uiclrset.key.tertiary
				cornertab("mid").Parent=innerbar
				cornertab("mid").Parent=outerbar

				local label=Instance.new("TextLabel",holder)
				label.Position=UDim2.fromScale(.025,0)
				label.BackgroundTransparency=1
				label.TextColor3=Color3.new(1,1,1)
				label.Text=name3
				label.TextScaled=true
				label.Size=UDim2.fromScale(1,.5)
				label.TextXAlignment=Enum.TextXAlignment.Left

				local function update(value)
					value=math.min(1,value)
					value=math.max(0,value)
					innerbar.Size=UDim2.fromScale(value,1)
					if value>=1 then
						outerbar.Size=UDim2.fromScale(0,1)
					elseif value<=0 then
						outerbar.Size=UDim2.fromScale(1,1)
					else
						outerbar.Size=UDim2.fromScale(1-value-0.02,1)
					end
				end

				function toret4.set(val)
					if typeof(val)=="number"then update(val) end
				end
				
				function toret4.display(strin)
					if strin==nil then
						label.Text=name3
					else
						local str=strin
						if typeof(strin)~="string"then
							str=tostring(strin)
						end
						label.Text=name3.."; "..str
					end
				end

				for _, v in holder:GetDescendants() do
					if propexists(v,"ZIndex") then
						v.ZIndex=-1
					end
				end

				update(default)
				table.insert(amtofstats,{instance=holder,prop=toret4})
				updateelements()
				
				function toret4.remove()
					updateelements()
					table.clear(toret4)
					table.remove(amtofstats,tonumber(holder.Name))
					holder:Destroy()
					updateelements()
				end

				return toret4
			end
			
			function toret3.remove()
				updatetabs()
				for i = #amtofstats, 1, -1 do
					amtofstats[i].prop.remove()
				end
				table.remove(amtofwidgets,tonumber(tab.Name))
				tab:Destroy()
				table.clear(toret3)
				updatetabs()
			end

			return toret3
		end

		function toret2.showclrset()
			local col=toret2.tab("color set")
			for i, v in uiclrset do
				if typeof(v)=="Color3"then
					local aa=col.label(tostring(i)).instance
					aa.BackgroundColor3=v
					aa.Size=UDim2.fromOffset(200,17.5)
				elseif typeof(v)=="table"then
					local col1=toret2.tab(tostring(i))
					for ii, vv in v do
						local a=col1.label(tostring(ii)).instance
						a.BackgroundColor3=vv
						a.Size=UDim2.fromOffset(200,50)
					end
				end
			end
		end
		
		function toret2.remove()
			for i = #amtoftabs, 1, -1 do
				amtoftabs[i].prop.remove()
			end
			for i = #amtofwidgets, 1, -1 do
				amtofwidgets[i].prop.remove()
			end
			keybindlistener:Disconnect()
			table.clear(toret2)
			window:Destroy()
		end
		
		return toret2
	end 

	function toret1.example(clr)
		local a1=toret1.window(nil,"X",clr)
		local b1=a1.tab("Player")
		local b2=a1.tab("Humanoid")
		local b3=a1.tab("About")
		local b4=a1.tab("Classes")
		local b5=a1.tab(".remove() test")
		local c1=a1.widget("Stats")
		local c2=a1.widget("Performance")
		local c3=a1.widget("Private Widget",false)

		b1.label("Username; "..game.Players.LocalPlayer.Name)
		b1.label("Displayname; "..game.Players.LocalPlayer.DisplayName)
		b1.label("UserId; "..game.Players.LocalPlayer.UserId)
		b2.toggle("Speed Boost").changed:connect(function(state)
			local char=game:GetService("Players").LocalPlayer.Character
			if state then
				if char then
					char.Humanoid.WalkSpeed=48
				end
			else
				if char then
					char.Humanoid.WalkSpeed=16
				end
			end
		end)
		b2.toggle("Jump Boost").changed:connect(function(state)
			local char=game:GetService("Players").LocalPlayer.Character
			if state then
				if char then
					char.Humanoid.JumpHeight=10
				end
			else
				if char then
					char.Humanoid.JumpHeight=5
				end
			end
		end)
		b2.button("reset").clicked:Connect(function()
			local char=game:GetService("Players").LocalPlayer.Character
			if char then
				char.Humanoid.Health=0
			end
		end)
		b2.inputbox("health","100").changed:connect(function(newvalue)
			local value=tonumber(newvalue)
			if value then
				local char=game:GetService("Players").LocalPlayer.Character
				if char then
					char.Humanoid.Health=value
				end
			end
		end)
		b3.label("Example by Lunaetheris")
		b3.label(versionn)

		b4.label("label")
		b4.button("button")
		b4.toggle("toggle")
		b4.toggle("PrivateWidget").changed:connect(function(state)
			c3.setvisibility(state)
		end)
		b4.inputbox("inputbox","default")
		b5.button("newButton").clicked:Connect(function()
			local temp1=b5.button("Button; press to remove")
			temp1.clicked:Connect(function()
				temp1.remove()
			end)
		end)
		b5.button("newTab").clicked:Connect(function()
			local temp1=a1.tab("new Tab")
			local temp2=temp1.button(".remove()")
			temp2.clicked:Connect(function()
				temp1.remove()
			end)
		end)
		b5.button(".remove() window").clicked:Connect(function()
			a1.remove()
		end)
		
		local fpsc=c2.progressbar("fps",0)
		game:GetService("RunService").RenderStepped:Connect(function(delta)
			local temp1=1/delta
			fpsc.set(math.floor(temp1)/240)
			fpsc.display(temp1)
		end)

		a1.showclrset()
	end

	return toret1
end

function lib.newevent()
	local funcs = {}
	local funcToCall = {}
	local funcadd = 1

	function funcs:connect(func)
		local address = tostring(funcadd)
		funcToCall[address] = func
		funcadd += 1

		return {
			disconnect = function()
				funcToCall[address] = nil
			end
		}
	end

	function funcs:once(func)
		local connection
		connection = funcs:connect(function(...)
			connection:disconnect()
			func(...)
		end)
		return connection
	end

	function funcs:fire(...)
		for _, functionn in funcToCall do
			if functionn then
				local s, e = pcall(functionn, ...)
				if not s then
					warn("eventpp call fail: " .. tostring(e))
				end
			end
		end
	end

	function funcs:disconnectall()
		funcToCall = {}
	end

	function funcs:destroy()
		funcToCall = {}
		funcs = nil
	end

	return funcs
end

function lib.vpp(value,fps)
	local val = value
	local curval = val
	local delta = fps or 1/30
	local funcs = {}
	local funcadd = 1
	local funcToCall = {}
	funcs["changed"] = {}
	funcs.value = val
	local cor = coroutine.create(function()
		while task.wait(delta) do
			local nowval = funcs.value
			if nowval ~= curval then
				curval = nowval
				for _, functionn in funcToCall do
					if functionn ~= nil then
						local s,e = pcall(function()
							functionn(nowval)
						end)
						if not s then
							print("vpp call fail: "..tostring(e))
						end
					end
				end
			end
		end
	end)
	coroutine.resume(cor)
	function funcs.changed:connect(func)
		local address = funcadd
		funcToCall[tostring(address)]=func
		funcadd+=1
		return {disconnect = function() funcToCall[tostring(address)]=nil end}
	end
	function funcs:destroy()
		funcToCall = {}
		coroutine.close(cor)
		funcs = nil
	end
	--[[
	local metatab={
		__newindex=function(t,key,val)
			
		end,
	}
	setmetatable(funcs,metatab)]]
	return funcs	
end

return lib
-- ignore i needed ts for github steak
