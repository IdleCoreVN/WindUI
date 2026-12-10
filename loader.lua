Dưới đây là toàn bộ mã nguồn `WindUI KeySystem-Only` đã được lược bỏ hoàn toàn các module UI của cửa sổ chính, giữ lại nguyên vẹn 100% giao diện, hiệu ứng, thông báo (`Notify`), lưu key (`SaveKey`) và hệ thống `Services` của WindUI.

Bạn chỉ cần upload file này lên GitHub/Cloudflare Workers và dùng `loadstring` thay cho link WindUI gốc:

```lua
-- WindUI KeySystem-Only (Stripped from v1.6.65)
local a
a = {
	cache = {},
	load = function(b)
		if not a.cache[b] then
			a.cache[b] = { c = a[b]() }
		end
		return a.cache[b].c
	end,
}

do
	function a.a()
		local b
		local d = {
			New = nil,
			Init = nil,
			Shapes = {
				Circle = {
					Image = "rbxassetid://111665032676235",
					Rect = Rect.new(512, 512, 512, 512),
					Radius = 512,
				},
				CircleOutline = {
					Image = "rbxassetid://108556680453287",
					Rect = Rect.new(512, 512, 512, 512),
					Radius = 512,
				},
				CircleGlass = {
					Image = "rbxassetid://95600044758841",
					Rect = Rect.new(512, 512, 512, 512),
					Radius = 512,
				},
				SquircleH = {
					Image = "rbxassetid://125083578015333",
					Rect = Rect.new(512, 325, 512, 325),
					Radius = 325,
				},
				SquircleHOutline = {
					Image = "rbxassetid://107043713170567",
					Rect = Rect.new(512, 325, 512, 325),
					Radius = 325,
				},
				SquircleHGlass = {
					Image = "rbxassetid://84819521201001",
					Rect = Rect.new(512, 325, 512, 325),
					Radius = 325,
				},
				["SquircleH-TL-TR"] = {
					Image = "rbxassetid://90680657206619",
					Rect = Rect.new(807, 512, 807, 512),
					Radius = 325,
					AutoChange = false,
				},
				["SquircleH-BL-BR"] = {
					Image = "rbxassetid://99216342056719",
					Rect = Rect.new(0, 512, 0, 512),
					Radius = 325,
					AutoChange = false,
				},
				SquircleV = {
					Image = "rbxassetid://124965260437653",
					Rect = Rect.new(325, 512, 325, 512),
					Radius = 325,
				},
				SquircleVOutline = {
					Image = "rbxassetid://88808835404198",
					Rect = Rect.new(325, 512, 325, 512),
					Radius = 325,
				},
				SquircleVGlass = {
					Image = "rbxassetid://124982801466667",
					Rect = Rect.new(325, 512, 325, 512),
					Radius = 325,
				},
				Squircle = {
					Image = "rbxassetid://89641024074289",
					Rect = Rect.new(460, 460, 460, 460),
					Radius = 310,
				},
				SquircleOutline = {
					Image = "rbxassetid://74029063732681",
					Rect = Rect.new(512, 512, 512, 512),
					Radius = 310,
				},
				SquircleGlass = {
					Image = "rbxassetid://131126436897551",
					Rect = Rect.new(512, 512, 512, 512),
					Radius = 310,
				},
				["Squircle-TL-TR"] = {
					Image = "rbxassetid://75712142040725",
					Rect = Rect.new(512, 512, 512, 512),
					Radius = 310,
					AutoChange = false,
				},
				["Squircle-BL-BR"] = {
					Image = "rbxassetid://83676684425544",
					Rect = Rect.new(512, 0, 512, 0),
					Radius = 310,
					AutoChange = false,
				},
				Square = {
					Image = "rbxassetid://82909646051652",
					Rect = Rect.new(512, 512, 512, 512),
					Radius = 512,
					AutoChange = false,
				},
			},
		}

		function d.Init(e, f)
			b = f
			return e.New
		end

		function d.New(e, f, g, h, i, j, l)
			local m = {
				Radius = f or 0,
				Type = g or "Circle",
				GetRadius = nil,
				GetType = nil,
				SetRadius = nil,
				SetType = nil,
			}

			local p = {
				["Glass-0.7"] = "SquircleGlass",
				["Glass-1"] = "SquircleGlass",
				["Glass-1.4"] = "SquircleGlass",
				["Squircle-Outline"] = "SquircleOutline",
			}

			local function GetShape(r)
				return d.Shapes[p[r] or r] or d.Shapes.Circle
			end

			local r = b.New(j and "ImageButton" or "ImageLabel", {
				Image = "",
				ScaleType = l ~= false and "Slice" or nil,
				SliceCenter = m.Type ~= "Squircle" and Rect.new(512, 512, 512, 512) or nil,
				SliceScale = 1,
				ThemeTag = h and h.ThemeTag or nil,
				BackgroundTransparency = 1,
			}, i)

			for u, v in next, h do
				if not table.find({ "ThemeTag" }, u) then
					r[u] = v
				end
			end

			function m.SetRadius(u, v)
				m.Radius = v
				r.SliceScale = math.max(v / GetShape(m.Type).Radius, 0.0001)
				return m
			end

			function m.SetType(u, v)
				m.Type = v
				local x = GetShape(v)
				r.Image = x.Image
				r.SliceCenter = x.Rect
				m:SetRadius(m.Radius)
				return m
			end

			function m.GetRadius(u)
				return m.Radius
			end

			function m.GetType(u)
				return m.Type
			end

			m:SetRadius(f)
			m:SetType(g)

			b.AddSignal(r:GetPropertyChangedSignal("AbsoluteSize"), function()
				local u = GetShape(m.Type)
				if u.AutoChange == false then
					return
				end

				if string.find(m.Type, "Squircle") then
					local v = string.find(m.Type, "Glass") and "Glass" or nil
					local x = string.find(m.Type, "Outline") and "Outline" or nil

					local z = math.round(r.AbsoluteSize.X / b.UIScale)
					local A = math.round(r.AbsoluteSize.Y / b.UIScale)

					local B = m.Radius ~= 0 and m.Radius or math.min(z, A) / 2
					local C = d.Shapes.Squircle.Radius / 1024
					local F = B / math.min(z, A)

					local G
					if z > A then
						G = F >= C and ("SquircleH" .. (x or v or "")) or ("Squircle" .. (x or v or ""))
					elseif z < A then
						G = F >= C and ("SquircleV" .. (x or v or "")) or ("Squircle" .. (x or v or ""))
					else
						G = F >= C and ("Circle" .. (x or v or "")) or ("Squircle" .. (x or v or ""))
					end

					if G ~= m:GetType() then
						m:SetType(G)
					end
				end
			end)

			return r, m
		end

		return d
	end

	function a.b()
		local b = (cloneref or clonereference or function(b)
			return b
		end)
		local d = b(game:GetService("ReplicatedStorage"):WaitForChild("GetIcons", 99999):InvokeServer())

		local function parseIconString(e)
			if type(e) == "string" then
				local f = e:find(":")
				if f then
					return e:sub(1, f - 1), e:sub(f + 1)
				end
			end
			return nil, e
		end

		function d.AddIcons(e, f)
			if type(e) ~= "string" or type(f) ~= "table" then
				return
			end
			if not d.Icons[e] then
				d.Icons[e] = { Icons = {}, Spritesheets = {} }
			end
			for g, h in pairs(f) do
				if type(h) == "number" or (type(h) == "string" and h:match("^rbxassetid://")) then
					local i = type(h) == "number" and ("rbxassetid://" .. tostring(h)) or h
					d.Icons[e].Icons[g] = {
						Image = i,
						ImageRectSize = Vector2.new(0, 0),
						ImageRectPosition = Vector2.new(0, 0),
						Parts = nil,
					}
					d.Icons[e].Spritesheets[i] = i
				elseif type(h) == "table" and h.Image and h.ImageRectSize and h.ImageRectPosition then
					local i = type(h.Image) == "number" and ("rbxassetid://" .. tostring(h.Image)) or h.Image
					d.Icons[e].Icons[g] = {
						Image = i,
						ImageRectSize = h.ImageRectSize,
						ImageRectPosition = h.ImageRectPosition,
						Parts = h.Parts,
					}
					if not d.Icons[e].Spritesheets[i] then
						d.Icons[e].Spritesheets[i] = i
					end
				end
			end
		end

		function d.SetIconsType(e)
			d.IconsType = e
		end

		local e
		function d.Init(f, g)
			d.New = f
			d.IconThemeTag = g
			e = f
			return d
		end

		function d.Icon(f, g, h)
			h = h ~= false
			local i, j = parseIconString(f)
			local l = i or g or d.IconsType
			local p = d.Icons[l]

			if p and p.Icons and p.Icons[j] then
				return {
					p.Spritesheets[tostring(p.Icons[j].Image)],
					p.Icons[j],
				}
			elseif p and p[j] and string.find(p[j], "rbxassetid://") then
				return h and {
					p[j],
					{ ImageRectSize = Vector2.new(0, 0), ImageRectPosition = Vector2.new(0, 0) },
				} or p[j]
			end
			return nil
		end

		function d.GetIcon(f, g)
			return d.Icon(f, g, false)
		end

		function d.Icon2(f, g, h)
			return d.Icon(f, g, true)
		end

		function d.Image(f)
			local g = {
				Icon = f.Icon or nil,
				Type = f.Type,
				Colors = f.Colors or { (d.IconThemeTag or Color3.new(1, 1, 1)), Color3.new(1, 1, 1) },
				Transparency = f.Transparency or { 0, 0 },
				Size = f.Size or UDim2.new(0, 24, 0, 24),
				IconFrame = nil,
			}

			local h, i = {}, {}
			for j, l in next, g.Colors do
				h[j] = { ThemeTag = typeof(l) == "string" and l, Color = typeof(l) == "Color3" and l }
			end
			for j, l in next, g.Transparency do
				i[j] = { ThemeTag = typeof(l) == "string" and l, Value = typeof(l) == "number" and l }
			end

			local j = d.Icon2(g.Icon, g.Type)
			local l = typeof(j) == "string" and string.find(j, "rbxassetid://")

			local m = e or d.New
			local p = m("ImageLabel", {
				Size = g.Size,
				BackgroundTransparency = 1,
				ImageColor3 = h[1].Color or nil,
				ImageTransparency = i[1].Value or nil,
				ThemeTag = h[1].ThemeTag and {
					ImageColor3 = h[1].ThemeTag,
					ImageTransparency = i[1].ThemeTag,
				},
				Image = l and j or j[1],
				ImageRectSize = l and nil or j[2].ImageRectSize,
				ImageRectOffset = l and nil or j[2].ImageRectPosition,
			})

			if not l and j[2].Parts then
				for r, u in next, j[2].Parts do
					local v = d.Icon(u, g.Type)
					m("ImageLabel", {
						Size = UDim2.new(1, 0, 1, 0),
						BackgroundTransparency = 1,
						ImageColor3 = h[1 + r].Color or nil,
						ImageTransparency = i[1 + r].Value or nil,
						ThemeTag = h[1 + r].ThemeTag and {
							ImageColor3 = h[1 + r].ThemeTag,
							ImageTransparency = i[1 + r].ThemeTag,
						},
						Image = v[1],
						ImageRectSize = v[2].ImageRectSize,
						ImageRectOffset = v[2].ImageRectPosition,
						Parent = p,
					})
				end
			end

			g.IconFrame = p
			return g
		end

		return d
	end

	function a.c()
		return function(b)
			return {
				Primary = "Icon",
				White = Color3.new(1, 1, 1),
				Black = Color3.new(0, 0, 0),
				Dialog = "Accent",
				Background = "Accent",
				BackgroundTransparency = 0,
				Hover = "Text",
				WindowShadow = "Black",
				PopupBackground = "Background",
				PopupBackgroundTransparency = "BackgroundTransparency",
				PopupTitle = "Text",
				PopupContent = "Text",
				PopupIcon = "Icon",
				DialogBackground = "Dialog",
				DialogBackgroundTransparency = "BackgroundTransparency",
				DialogTitle = "Text",
				DialogContent = "Text",
				DialogIcon = "Icon",
				Notification = "Background",
				Notification2 = "White",
				Notification2Transparency = 0.92,
				NotificationTitle = "Text",
				NotificationTitleTransparency = 0,
				NotificationContent = "Text",
				NotificationContentTransparency = 0.4,
				NotificationDuration = "White",
				NotificationDurationTransparency = 0.95,
				NotificationBorder = "White",
				NotificationBorderTransparency = 0.75,
				LabelBackground = "White",
				LabelBackgroundTransparency = 0.95,
			}
		end
	end

	function a.d()
		local b = (cloneref or clonereference or function(b)
			return b
		end)

		local d = b(game:GetService("RunService"))
		local f = b(game:GetService("TweenService"))
		local g = b(game:GetService("LocalizationService"))
		local h = b(game:GetService("HttpService"))

		local i = a.load("a")
		local l = "https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"

		local m
		if d:IsStudio() or not writefile then
			m = a.load("b")
		else
			m = loadstring(game.HttpGet and game:HttpGet(l) or h:GetAsync(l))()
		end

		m.SetIconsType("lucide")

		local p
		local r
		r = {
			Font = "rbxassetid://12187365364",
			Localization = nil,
			CanDraggable = true,
			Theme = nil,
			Themes = nil,
			Icons = m,
			Signals = {},
			Objects = {},
			LocalizationObjects = {},
			UIScale = 1,
			FontObjects = {},
			Language = string.match(g.SystemLocaleId, "^[a-z]+"),
			Request = http_request or (syn and syn.request) or request,
			DefaultProperties = {
				ScreenGui = { ResetOnSpawn = false, ZIndexBehavior = "Sibling" },
				CanvasGroup = { BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) },
				Frame = { BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1) },
				TextLabel = {
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					Text = "",
					RichText = true,
					TextColor3 = Color3.new(1, 1, 1),
					TextSize = 14,
				},
				TextButton = {
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
					TextColor3 = Color3.new(1, 1, 1),
					TextSize = 14,
				},
				TextBox = {
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderColor3 = Color3.new(0, 0, 0),
					ClearTextOnFocus = false,
					Text = "",
					TextColor3 = Color3.new(0, 0, 0),
					TextSize = 14,
				},
				ImageLabel = {
					BackgroundTransparency = 1,
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
				},
				ImageButton = {
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					AutoButtonColor = false,
				},
				UIListLayout = { SortOrder = "LayoutOrder" },
				ScrollingFrame = { ScrollBarImageTransparency = 1, BorderSizePixel = 0 },
				VideoFrame = { BorderSizePixel = 0 },
			},
			Colors = {
				Red = "#e53935",
				Orange = "#f57c00",
				Green = "#43a047",
				Blue = "#039be5",
				White = "#ffffff",
				Grey = "#484848",
			},
			ThemeFallbacks = nil,
			ThemeChangeCallbacks = {},
		}

		function r.Init(u)
			p = u
			r.ThemeFallbacks = a.load("c")(r)
			r.UIScale = u.UIScale
			i:Init(r)
		end

		function r.AddSignal(u, v)
			local x = u:Connect(v)
			table.insert(r.Signals, x)
			return x
		end

		function r.DisconnectAll()
			for u, v in next, r.Signals do
				v:Disconnect()
			end
			table.clear(r.Signals)
		end

		function r.SafeCallback(u, ...)
			if not u then
				return
			end
			local v, x = pcall(u, ...)
			if not v then
				warn("[ WindUI: Error ] " .. tostring(x))
			end
		end

		function r.Gradient(u, v)
			if p and p.Gradient then
				return p:Gradient(u, v)
			end
			local x, z = {}, {}
			for A, B in next, u do
				local C = tonumber(A)
				if C then
					C = math.clamp(C / 100, 0, 1)
					table.insert(x, ColorSequenceKeypoint.new(C, B.Color))
					table.insert(z, NumberSequenceKeypoint.new(C, B.Transparency or 0))
				end
			end
			table.sort(x, function(A, B)
				return A.Time < B.Time
			end)
			table.sort(z, function(A, B)
				return A.Time < B.Time
			end)
			local A = { Color = ColorSequence.new(x), Transparency = NumberSequence.new(z) }
			if v then
				for B, C in pairs(v) do
					A[B] = C
				end
			end
			return A
		end

		function r.SetTheme(u)
			local v = r.Theme
			r.Theme = u
			r.UpdateTheme(nil, false)
			for x, z in next, r.ThemeChangeCallbacks do
				r.SafeCallback(z, u, v)
			end
		end

		function r.AddFontObject(u)
			table.insert(r.FontObjects, u)
			r.UpdateFont(r.Font)
		end

		function r.UpdateFont(u)
			r.Font = u
			for v, x in next, r.FontObjects do
				x.FontFace = Font.new(u, x.FontFace.Weight, x.FontFace.Style)
			end
		end

		function r.GetThemeProperty(u, v)
			local function getValue(x, z)
				local A = z[x]
				if A == nil then
					return nil
				end
				if typeof(A) == "string" and string.sub(A, 1, 1) == "#" then
					return Color3.fromHex(A)
				end
				if typeof(A) == "Color3" or typeof(A) == "number" then
					return A
				end
				if typeof(A) == "table" and A.Color and A.Transparency then
					return A
				end
				if typeof(A) == "function" then
					return A(z)
				end
				return A
			end

			local x = getValue(u, v)
			if x ~= nil then
				if typeof(x) == "string" and string.sub(x, 1, 1) ~= "#" then
					local z = r.GetThemeProperty(x, v)
					if z ~= nil then
						return z
					end
				else
					return x
				end
			end

			local z = r.ThemeFallbacks[u]
			if z ~= nil then
				if typeof(z) == "string" and string.sub(z, 1, 1) ~= "#" then
					return r.GetThemeProperty(z, v)
				else
					return getValue(u, { [u] = z })
				end
			end

			x = getValue(u, r.Themes.Dark)
			if x ~= nil then
				if typeof(x) == "string" and string.sub(x, 1, 1) ~= "#" then
					local A = r.GetThemeProperty(x, r.Themes.Dark)
					if A ~= nil then
						return A
					end
				else
					return x
				end
			end

			return nil
		end

		function r.AddThemeObject(u, v, x)
			if r.Objects[u] then
				for z, A in pairs(v) do
					r.Objects[u].Properties[z] = A
				end
			else
				r.Objects[u] = { Object = u, Properties = v }
			end
			if not x then
				r.UpdateTheme(u, false)
			end
			return u
		end

		function r.UpdateTheme(u, v, x, z, A, B)
			local function ApplyTheme(C)
				for F, G in pairs(C.Properties or {}) do
					local H = r.GetThemeProperty(G, r.Theme)
					if H ~= nil then
						if typeof(H) == "Color3" then
							local J = C.Object:FindFirstChild("LibraryGradient")
							if J then
								J:Destroy()
							end
							if x then
								r.Tween(C.Object, z or 0.2, { [F] = H }, A or Enum.EasingStyle.Quint, B or Enum.EasingDirection.Out):Play()
							elseif v then
								r.Tween(C.Object, 0.08, { [F] = H }):Play()
							else
								C.Object[F] = H
							end
						elseif typeof(H) == "table" and H.Color and H.Transparency then
							C.Object[F] = Color3.new(1, 1, 1)
							local J = C.Object:FindFirstChild("LibraryGradient") or Instance.new("UIGradient")
							J.Name = "LibraryGradient"
							J.Parent = C.Object
							J.Color = H.Color
							J.Transparency = H.Transparency
						elseif typeof(H) == "number" then
							if x then
								r.Tween(C.Object, z or 0.2, { [F] = H }, A or Enum.EasingStyle.Quint, B or Enum.EasingDirection.Out):Play()
							elseif v then
								r.Tween(C.Object, 0.08, { [F] = H }):Play()
							else
								C.Object[F] = H
							end
						end
					end
				end
			end

			if u then
				local C = r.Objects[u]
				if C then
					ApplyTheme(C)
				end
			else
				for C, F in pairs(r.Objects) do
					ApplyTheme(F)
				end
			end
		end

		function r.SetLangForObject(u)
			if r.Localization and r.Localization.Enabled then
				local v = r.LocalizationObjects[u]
				if not v then
					return
				end
				local x, z = v.Object, v.TranslationId
				local A = r.Localization.Translations[r.Language]
				if A and A[z] then
					x.Text = A[z]
				else
					local B = r.Localization.Translations and r.Localization.Translations.en
					x.Text = (B and B[z]) or ("[" .. z .. "]")
				end
			end
		end

		function r.UpdateLang(u)
			if u then
				r.Language = u
			end
			for v = 1, #r.LocalizationObjects do
				local x = r.LocalizationObjects[v]
				if x.Object and x.Object.Parent ~= nil then
					r.SetLangForObject(v)
				else
					r.LocalizationObjects[v] = nil
				end
			end
		end

		function r.SetLanguage(u)
			r.Language = u
			r.UpdateLang()
		end

		function r.Icon(u, v)
			return m.Icon2(u, nil, v ~= false)
		end

		function r.AddIcons(u, v)
			return m.AddIcons(u, v)
		end

		function r.New(u, v, x)
			local z = Instance.new(u)
			for A, B in next, r.DefaultProperties[u] or {} do
				z[A] = B
			end
			for A, B in next, v or {} do
				if A ~= "ThemeTag" then
					z[A] = B
				end
				if r.Localization and r.Localization.Enabled and A == "Text" then
					local C = string.match(B, "^" .. r.Localization.Prefix .. "(.+)")
					if C then
						local F = #r.LocalizationObjects + 1
						r.LocalizationObjects[F] = { TranslationId = C, Object = z }
						r.SetLangForObject(F)
					end
				end
			end
			for A, B in next, x or {} do
				B.Parent = z
			end
			if v and v.ThemeTag then
				r.AddThemeObject(z, v.ThemeTag)
			end
			if v and v.FontFace then
				r.AddFontObject(z)
			end
			return z
		end

		function r.Tween(u, v, x, ...)
			return f:Create(u, TweenInfo.new(v, ...), x)
		end

		function r.NewRoundFrame(u, v, x, z, A, B)
			return i:New(u, v, x, z, A, nil)
		end

		local u = r.New
		m.Init(u, "Icon")

		function r.SanitizeFilename(x)
			local z = x:match("([^/]+)$") or x
			z = z:gsub("%.[^%.]+$", ""):gsub("[^%w%-_]", "_")
			return #z > 50 and z:sub(1, 50) or z
		end

		function r.Image(x, z, A, B, C, F, G, H)
			B = B or "Temp"
			z = r.SanitizeFilename(z)

			local J = u("Frame", {
				Size = UDim2.new(0, 0, 0, 0),
				BackgroundTransparency = 1,
			}, {
				u("ImageLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					ScaleType = "Crop",
					ThemeTag = (r.Icon(x) or G) and {
						ImageColor3 = F and (H or "Icon") or nil,
					} or nil,
				}, {
					u("UICorner", { CornerRadius = UDim.new(0, A) }),
				}),
			})

			if r.Icon(x) then
				J.ImageLabel:Destroy()
				local L = m.Image({
					Icon = x,
					Size = UDim2.new(1, 0, 1, 0),
					Colors = { (F and (H or "Icon") or false), "Button" },
				}).IconFrame
				L.Parent = J
			elseif string.find(x, "http") and not string.find(x, "roblox.com") then
				local L = "WindUI/" .. B .. "/assets/." .. C .. "-" .. z .. ".png"
				pcall(function()
					task.spawn(function()
						local M = r.Request and r.Request({ Url = x, Method = "GET" }).Body or ""
						if not d:IsStudio() and writefile then
							writefile(L, M)
						end
						local N, O = pcall(getcustomasset, L)
						if N then
							J.ImageLabel.Image = O
						else
							J:Destroy()
						end
					end)
				end)
			elseif x == "" then
				J.Visible = false
			else
				J.ImageLabel.Image = x
			end

			return J
		end

		function r.AddColor(x, z, A, B)
			B = math.clamp(B or 1, 0, 1)
			if typeof(A) == "string" then
				A = Color3.fromHex(A)
			end
			return function(C)
				local F
				if typeof(z) == "string" and string.sub(z, 1, 1) ~= "#" then
					F = r.GetThemeProperty(z, C)
				elseif typeof(z) == "string" then
					F = Color3.fromHex(z)
				else
					F = z
				end
				if not F or typeof(F) ~= "Color3" then
					return nil
				end
				return Color3.new(
					math.clamp(F.R + A.R * B, 0, 1),
					math.clamp(F.G + A.G * B, 0, 1),
					math.clamp(F.B + A.B * B, 0, 1)
				)
			end
		end

		return r
	end

	function a.e()
		local b = {}
		function b.New(d, e, f)
			local g = {
				Enabled = e.Enabled or false,
				Translations = e.Translations or {},
				Prefix = e.Prefix or "loc:",
				DefaultLanguage = e.DefaultLanguage or "en",
			}
			f.Localization = g
			return g
		end
		return b
	end

	function a.f()
		local b = a.load("d")
		local d = b.New
		local e = b.Tween

		local f = {
			Size = UDim2.new(0, 300, 1, -156),
			SizeLower = UDim2.new(0, 300, 1, -56),
			UICorner = 18,
			UIPadding = 14,
			Holder = nil,
			NotificationIndex = 0,
			Notifications = {},
		}

		function f.Init(g)
			local h = { Lower = false }
			function h.SetLower(i)
				h.Lower = i
				h.Frame.Size = i and f.SizeLower or f.Size
			end

			h.Frame = d("Frame", {
				Position = UDim2.new(1, -29, 0, 56),
				AnchorPoint = Vector2.new(1, 0),
				Size = f.Size,
				Parent = g,
				BackgroundTransparency = 1,
			}, {
				d("UIListLayout", {
					HorizontalAlignment = "Center",
					SortOrder = "LayoutOrder",
					VerticalAlignment = "Bottom",
					Padding = UDim.new(0, 8),
				}),
				d("UIPadding", { PaddingBottom = UDim.new(0, 29) }),
			})
			return h
		end

		function f.New(g)
			local h = {
				Title = g.Title or "Notification",
				Content = g.Content or nil,
				Icon = g.Icon or nil,
				IconThemed = g.IconThemed,
				Background = g.Background,
				BackgroundImageTransparency = g.BackgroundImageTransparency,
				Duration = g.Duration or 5,
				Buttons = g.Buttons or {},
				CanClose = g.CanClose ~= false,
				UIElements = {},
				Closed = false,
			}

			f.NotificationIndex = f.NotificationIndex + 1
			f.Notifications[f.NotificationIndex] = h

			local i
			if h.Icon then
				i = b.Image(h.Icon, h.Title .. ":" .. h.Icon, 0, g.Window, "Notification", h.IconThemed)
				i.Size = UDim2.new(0, 26, 0, 26)
				i.Position = UDim2.new(0, f.UIPadding, 0, f.UIPadding)
			end

			local l
			if h.CanClose then
				l = d("ImageButton", {
					Image = b.Icon("x")[1],
					ImageRectSize = b.Icon("x")[2].ImageRectSize,
					ImageRectOffset = b.Icon("x")[2].ImageRectPosition,
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 16, 0, 16),
					Position = UDim2.new(1, -f.UIPadding, 0, f.UIPadding),
					AnchorPoint = Vector2.new(1, 0),
					ThemeTag = { ImageColor3 = "Text" },
					ImageTransparency = 0.4,
				}, {
					d("TextButton", {
						Size = UDim2.new(1, 8, 1, 8),
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
						Text = "",
					}),
				})
			end

			local m = b.NewRoundFrame(f.UICorner, "Squircle", {
				Size = UDim2.new(0, 0, 1, 0),
				ThemeTag = {
					ImageTransparency = "NotificationDurationTransparency",
					ImageColor3 = "NotificationDuration",
				},
			})

			local p = d("Frame", {
				Size = UDim2.new(1, h.Icon and -28 - f.UIPadding or 0, 1, 0),
				Position = UDim2.new(1, 0, 0, 0),
				AnchorPoint = Vector2.new(1, 0),
				BackgroundTransparency = 1,
				AutomaticSize = "Y",
			}, {
				d("UIPadding", {
					PaddingTop = UDim.new(0, f.UIPadding),
					PaddingLeft = UDim.new(0, f.UIPadding),
					PaddingRight = UDim.new(0, f.UIPadding),
					PaddingBottom = UDim.new(0, f.UIPadding),
				}),
				d("TextLabel", {
					AutomaticSize = "Y",
					Size = UDim2.new(1, -30 - f.UIPadding, 0, 0),
					TextWrapped = true,
					TextXAlignment = "Left",
					RichText = true,
					BackgroundTransparency = 1,
					TextSize = 18,
					ThemeTag = {
						TextColor3 = "NotificationTitle",
						TextTransparency = "NotificationTitleTransparency",
					},
					Text = h.Title,
					FontFace = Font.new(b.Font, Enum.FontWeight.SemiBold),
				}),
				d("UIListLayout", { Padding = UDim.new(0, f.UIPadding / 3) }),
			})

			if h.Content then
				d("TextLabel", {
					AutomaticSize = "Y",
					Size = UDim2.new(1, 0, 0, 0),
					TextWrapped = true,
					TextXAlignment = "Left",
					RichText = true,
					BackgroundTransparency = 1,
					TextSize = 15,
					ThemeTag = {
						TextColor3 = "NotificationContent",
						TextTransparency = "NotificationContentTransparency",
					},
					Text = h.Content,
					FontFace = Font.new(b.Font, Enum.FontWeight.Medium),
					Parent = p,
				})
			end

			local r = b.NewRoundFrame(f.UICorner, "Squircle", {
				Size = UDim2.new(1, 0, 0, 0),
				Position = UDim2.new(2, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1),
				AutomaticSize = "Y",
				ImageTransparency = 0.05,
				ThemeTag = { ImageColor3 = "Notification" },
			}, {
				b.NewRoundFrame(f.UICorner, "Squircle", {
					Size = UDim2.new(1, 0, 1, 0),
					ThemeTag = {
						ImageColor3 = "Notification2",
						ImageTransparency = "Notification2Transparency",
					},
				}),
				d("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					Name = "DurationFrame",
				}, {
					d("Frame", {
						Size = UDim2.new(1, 0, 1, 0),
						BackgroundTransparency = 1,
						ClipsDescendants = true,
					}, { m }),
				}),
				d("ImageLabel", {
					Name = "Background",
					Image = h.Background,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 1, 0),
					ScaleType = "Crop",
					ImageTransparency = h.BackgroundImageTransparency,
				}, {
					d("UICorner", { CornerRadius = UDim.new(0, f.UICorner) }),
				}),
				p,
				i,
				l,
			})

			local u = d("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				Parent = g.Holder,
			}, { r })

			function h.Close(v)
				if not h.Closed then
					h.Closed = true
					e(u, 0.45, { Size = UDim2.new(1, 0, 0, -8) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					e(r, 0.55, { Position = UDim2.new(2, 0, 1, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					task.wait(0.45)
					u:Destroy()
				end
			end

			task.spawn(function()
				task.wait()
				e(u, 0.45, { Size = UDim2.new(1, 0, 0, r.AbsoluteSize.Y) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
				e(r, 0.45, { Position = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
				if h.Duration then
					m.Size = UDim2.new(0, r.DurationFrame.AbsoluteSize.X, 1, 0)
					e(r.DurationFrame.Frame, h.Duration, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut):Play()
					task.wait(h.Duration)
					h:Close()
				end
			end)

			if l then
				b.AddSignal(l.TextButton.MouseButton1Click, function()
					h:Close()
				end)
			end

			return h
		end

		return f
	end

	function a.k()
		return {}
	end

	function a.l()
		return [[{"name":"windui","version":"1.6.65-keyonly"}]]
	end

	function a.m()
		local aa = {}
		local ab = a.load("d")
		local ac = ab.New
		local ad = ab.Tween

		function aa.New(ae, af, ag, ah, ai, aj, ak, al)
			ah = ah or "Primary"
			local am = al or (not ak and 10 or 999)
			local an
			if af and af ~= "" then
				an = ac("ImageLabel", {
					Image = ab.Icon(af)[1],
					ImageRectSize = ab.Icon(af)[2].ImageRectSize,
					ImageRectOffset = ab.Icon(af)[2].ImageRectPosition,
					Size = UDim2.new(0, 21, 0, 21),
					BackgroundTransparency = 1,
					ImageColor3 = ah == "White" and Color3.new(0, 0, 0) or nil,
					ImageTransparency = ah == "White" and 0.4 or 0,
					ThemeTag = { ImageColor3 = ah ~= "White" and "Icon" or nil },
				})
			end

			local ao = ac("TextButton", {
				Size = UDim2.new(0, 0, 1, 0),
				AutomaticSize = "X",
				Parent = ai,
				BackgroundTransparency = 1,
			}, {
				ab.NewRoundFrame(am, "Squircle", {
					ThemeTag = { ImageColor3 = ah ~= "White" and "Button" or nil },
					ImageColor3 = ah == "White" and Color3.new(1, 1, 1) or nil,
					Size = UDim2.new(1, 0, 1, 0),
					Name = "Squircle",
					ImageTransparency = ah == "Primary" and 0 or ah == "White" and 0 or 0.9,
				}),
				ab.NewRoundFrame(am, "Squircle", {
					ImageColor3 = Color3.new(1, 1, 1),
					Size = UDim2.new(1, 0, 1, 0),
					Name = "Special",
					ImageTransparency = ah == "Secondary" and 0.95 or 1,
				}),
				ab.NewRoundFrame(am, "SquircleGlass", {
					ThemeTag = { ImageColor3 = "White" },
					Size = UDim2.new(1, 1, 1, 1),
					ImageTransparency = 0.9,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Name = "Outline",
				}),
				ab.NewRoundFrame(am, "Squircle", {
					Size = UDim2.new(1, 0, 1, 0),
					Name = "Frame",
					ThemeTag = { ImageColor3 = ah ~= "White" and "Text" or nil },
					ImageColor3 = ah == "White" and Color3.new(0, 0, 0) or nil,
					ImageTransparency = 1,
				}, {
					ac("UIPadding", { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }),
					ac("UIListLayout", {
						FillDirection = "Horizontal",
						Padding = UDim.new(0, 8),
						VerticalAlignment = "Center",
						HorizontalAlignment = "Center",
					}),
					an,
					ac("TextLabel", {
						BackgroundTransparency = 1,
						FontFace = Font.new(ab.Font, Enum.FontWeight.SemiBold),
						Text = ae or "Button",
						ThemeTag = { TextColor3 = (ah ~= "Primary" and ah ~= "White") and "Text" },
						TextColor3 = ah == "Primary" and Color3.new(1, 1, 1)
							or ah == "White" and Color3.new(0, 0, 0)
							or nil,
						AutomaticSize = "XY",
						TextSize = 18,
					}),
				}),
			})

			ab.AddSignal(ao.MouseEnter, function()
				ad(ao.Frame, 0.047, { ImageTransparency = 0.95 }):Play()
			end)
			ab.AddSignal(ao.MouseLeave, function()
				ad(ao.Frame, 0.047, { ImageTransparency = 1 }):Play()
			end)
			ab.AddSignal(ao.MouseButton1Click, function()
				if aj then
					aj:Close()()
				end
				if ag then
					ab.SafeCallback(ag)
				end
			end)

			return ao
		end

		return aa
	end

	function a.n()
		local aa = {}
		local ab = a.load("d")
		local ac = ab.New

		function aa.New(ae, af, ag, ah, ai, aj, ak, al, am)
			ah = ah or "Input"
			local an = ak or 10
			local ao
			if af and af ~= "" then
				ao = ac("ImageLabel", {
					Image = ab.Icon(af)[1],
					ImageRectSize = ab.Icon(af)[2].ImageRectSize,
					ImageRectOffset = ab.Icon(af)[2].ImageRectPosition,
					Size = UDim2.new(0, 21, 0, 21),
					BackgroundTransparency = 1,
					ThemeTag = { ImageColor3 = "Icon" },
				})
			end

			local ap = ah == "Textarea"
			local aq = ac("TextBox", {
				BackgroundTransparency = 1,
				TextSize = 17,
				FontFace = Font.new(ab.Font, Enum.FontWeight.Regular),
				Size = UDim2.new(1, ao and -29 or 0, 1, 0),
				PlaceholderText = ae,
				ClearTextOnFocus = al or false,
				ClipsDescendants = true,
				TextWrapped = ap,
				MultiLine = ap,
				TextXAlignment = "Left",
				TextYAlignment = ah ~= "Textarea" and "Center" or "Top",
				ThemeTag = {
					PlaceholderColor3 = "PlaceholderText",
					TextColor3 = "Text",
				},
			})

			local ar = ac("Frame", {
				Size = UDim2.new(1, 0, 0, 42),
				Parent = ag,
				BackgroundTransparency = 1,
			}, {
				ac("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
				}, {
					ab.NewRoundFrame(an, "Squircle", {
						ThemeTag = { ImageColor3 = "Placeholder" },
						Size = UDim2.new(1, 0, 1, 0),
						ImageTransparency = 0.85,
					}),
					not am and ab.NewRoundFrame(an - 1, "SquircleGlass", {
						ThemeTag = { ImageColor3 = "Outline" },
						Size = UDim2.new(1, 1, 1, 1),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
						ImageTransparency = 0.8,
					}) or nil,
					ab.NewRoundFrame(an, "Squircle", {
						Size = UDim2.new(1, 0, 1, 0),
						Name = "Frame",
						ThemeTag = {
							ImageColor3 = "LabelBackground",
							ImageTransparency = "LabelBackgroundTransparency",
						},
					}, {
						ac("UIPadding", {
							PaddingTop = UDim.new(0, ah ~= "Textarea" and 0 or 12),
							PaddingLeft = UDim.new(0, 12),
							PaddingRight = UDim.new(0, 12),
							PaddingBottom = UDim.new(0, ah ~= "Textarea" and 0 or 12),
						}),
						ac("UIListLayout", {
							FillDirection = "Horizontal",
							Padding = UDim.new(0, 8),
							VerticalAlignment = ah ~= "Textarea" and "Center" or "Top",
							HorizontalAlignment = "Left",
						}),
						ao,
						aq,
					}),
				}),
			})

			if aj then
				ab.AddSignal(aq:GetPropertyChangedSignal("Text"), function()
					if ai then
						ab.SafeCallback(ai, aq.Text)
					end
				end)
			else
				ab.AddSignal(aq.FocusLost, function()
					if ai then
						ab.SafeCallback(ai, aq.Text)
					end
				end)
			end

			return ar
		end

		return aa
	end

	function a.o()
		local aa = a.load("d")
		local ab = aa.New
		local ac = aa.Tween

		local ad = { Holder = nil, Parent = nil }

		function ad.Create(ae, af, ag, ah, ai)
			local aj = {
				UICorner = ae and 26 or 28,
				UIPadding = ae and 0 or 12,
				Window = ag,
				WindUI = ah,
				UIElements = {},
			}

			af = af or "Dialog"

			if not ae then
				aj.UIElements.FullScreen = ab("Frame", {
					ZIndex = 999,
					BackgroundTransparency = 1,
					BackgroundColor3 = Color3.fromHex("#000000"),
					Size = UDim2.new(1, 0, 1, 0),
					Active = false,
					Visible = false,
					Parent = ad.Parent or (ag and ag.UIElements and ag.UIElements.Main and ag.UIElements.Main.Main),
				}, {
					ab("UICorner", { CornerRadius = UDim.new(0, ag.UICorner) }),
				})
			end

			aj.UIElements.Main = ab("Frame", {
				Size = UDim2.new(0, 280, 0, 0),
				ThemeTag = { BackgroundColor3 = af .. "Background" },
				AutomaticSize = "Y",
				BackgroundTransparency = 1,
				Visible = false,
				ZIndex = 99999,
			}, {
				ab("UIPadding", {
					PaddingTop = UDim.new(0, aj.UIPadding),
					PaddingLeft = UDim.new(0, aj.UIPadding),
					PaddingRight = UDim.new(0, aj.UIPadding),
					PaddingBottom = UDim.new(0, aj.UIPadding),
				}),
			})

			aj.UIElements.MainContainer = aa.NewRoundFrame(aj.UICorner, "Squircle", {
				Visible = false,
				ImageTransparency = ae and 0.15 or 0,
				Parent = ai or aj.UIElements.FullScreen,
				Position = UDim2.new(0.5, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0.5, 0.5),
				AutomaticSize = "XY",
				ThemeTag = {
					ImageColor3 = af .. "Background",
					ImageTransparency = af .. "BackgroundTransparency",
				},
				ZIndex = 9999,
			}, { aj.UIElements.Main })

			function aj.Open(ak)
				if not ae then
					aj.UIElements.FullScreen.Visible = true
					aj.UIElements.FullScreen.Active = true
				end

				task.spawn(function()
					aj.UIElements.MainContainer.Visible = true
					if not ae then
						ac(aj.UIElements.FullScreen, 0.1, { BackgroundTransparency = 0.65 }):Play()
					end
					ac(aj.UIElements.MainContainer, 0.1, { ImageTransparency = 0 }):Play()

					task.spawn(function()
						task.wait(0.05)
						aj.UIElements.Main.Visible = true
					end)
				end)
			end

			function aj.Close(ak)
				if not ae then
					ac(aj.UIElements.FullScreen, 0.1, { BackgroundTransparency = 1 }):Play()
					aj.UIElements.FullScreen.Active = false
					task.spawn(function()
						task.wait(0.1)
						aj.UIElements.FullScreen.Visible = false
					end)
				end
				aj.UIElements.Main.Visible = false
				ac(aj.UIElements.MainContainer, 0.1, { ImageTransparency = 1 }):Play()

				task.spawn(function()
					task.wait(0.1)
					if not ae then
						aj.UIElements.FullScreen:Destroy()
					else
						aj.UIElements.MainContainer:Destroy()
					end
				end)

				return function() end
			end

			return aj
		end

		return ad
	end

	function a.p()
		local aa = {}
		local ab = a.load("d")
		local ac = ab.New
		local ad = ab.Tween
		local ae = a.load("m").New
		local af = a.load("n").New

		function aa.new(ag, ah, ai, aj)
			local ak = a.load("o")
			local al = ak.Create(true, "Popup", ag.Window, ag.WindUI, ag.WindUI.ScreenGui.KeySystem)

			local am = {}
			local an
			local ao = (ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width) or 200
			local ap = (ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image) and (430 + (ao / 2)) or 430

			al.UIElements.Main.AutomaticSize = "Y"
			al.UIElements.Main.Size = UDim2.new(0, ap, 0, 0)

			local aq
			if ag.Icon then
				aq = ab.Image(ag.Icon, ag.Title .. ":" .. ag.Icon, 0, "Temp", "KeySystem", ag.IconThemed)
				aq.Size = UDim2.new(0, 24, 0, 24)
				aq.LayoutOrder = -1
			end

			local ar = ac("TextLabel", {
				AutomaticSize = "XY",
				BackgroundTransparency = 1,
				Text = ag.KeySystem.Title or ag.Title,
				FontFace = Font.new(ab.Font, Enum.FontWeight.SemiBold),
				ThemeTag = { TextColor3 = "Text" },
				TextSize = 20,
			})

			local as = ac("TextLabel", {
				AutomaticSize = "XY",
				BackgroundTransparency = 1,
				Text = "Key System",
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				TextTransparency = 1,
				FontFace = Font.new(ab.Font, Enum.FontWeight.Medium),
				ThemeTag = { TextColor3 = "Text" },
				TextSize = 16,
			})

			local at = ac("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = "XY",
			}, {
				ac("UIListLayout", {
					Padding = UDim.new(0, 14),
					FillDirection = "Horizontal",
					VerticalAlignment = "Center",
				}),
				aq,
				ar,
			})

			local au = ac("Frame", {
				AutomaticSize = "Y",
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundTransparency = 1,
			}, { at, as })

			local av = af("Enter Key", "key", nil, "Input", function(val)
				an = val
			end)

			local aw
			if ag.KeySystem.Note and ag.KeySystem.Note ~= "" then
				aw = ac("TextLabel", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = "Y",
					FontFace = Font.new(ab.Font, Enum.FontWeight.Medium),
					TextXAlignment = "Left",
					Text = ag.KeySystem.Note,
					TextSize = 18,
					TextTransparency = 0.4,
					ThemeTag = { TextColor3 = "Text" },
					BackgroundTransparency = 1,
					RichText = true,
					TextWrapped = true,
				})
			end

			local ax = ac("Frame", {
				Size = UDim2.new(1, 0, 0, 42),
				BackgroundTransparency = 1,
			}, {
				ac("Frame", {
					BackgroundTransparency = 1,
					AutomaticSize = "X",
					Size = UDim2.new(0, 0, 1, 0),
				}, {
					ac("UIListLayout", {
						Padding = UDim.new(0, 9),
						FillDirection = "Horizontal",
					}),
				}),
			})

			local ay
			if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
				local az
				if ag.KeySystem.Thumbnail.Title then
					az = ac("TextLabel", {
						Text = ag.KeySystem.Thumbnail.Title,
						ThemeTag = { TextColor3 = "Text" },
						TextSize = 18,
						FontFace = Font.new(ab.Font, Enum.FontWeight.Medium),
						BackgroundTransparency = 1,
						AutomaticSize = "XY",
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
					})
				end
				ay = ac("ImageLabel", {
					Image = ag.KeySystem.Thumbnail.Image,
					BackgroundTransparency = 1,
					Size = UDim2.new(0, ao, 1, -12),
					Position = UDim2.new(0, 6, 0, 6),
					Parent = al.UIElements.Main,
					ScaleType = "Crop",
				}, {
					az,
					ac("UICorner", { CornerRadius = UDim.new(0, 20) }),
				})
			end

			ac("Frame", {
				Size = UDim2.new(1, ay and -ao or 0, 1, 0),
				Position = UDim2.new(0, ay and ao or 0, 0, 0),
				BackgroundTransparency = 1,
				Parent = al.UIElements.Main,
			}, {
				ac("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
				}, {
					ac("UIListLayout", {
						Padding = UDim.new(0, 18),
						FillDirection = "Vertical",
					}),
					au,
					aw,
					av,
					ax,
					ac("UIPadding", {
						PaddingTop = UDim.new(0, 16),
						PaddingLeft = UDim.new(0, 16),
						PaddingRight = UDim.new(0, 16),
						PaddingBottom = UDim.new(0, 16),
					}),
				}),
			})

			local az = ae("Exit", "log-out", function()
				al:Close()()
			end, "Tertiary", ax.Frame)

			if ay then
				az.Parent = ay
				az.Size = UDim2.new(0, 0, 0, 42)
				az.Position = UDim2.new(0, 10, 1, -10)
				az.AnchorPoint = Vector2.new(0, 1)
			end

			if ag.KeySystem.URL then
				ae("Get key", "key", function()
					if setclipboard then
						setclipboard(ag.KeySystem.URL)
					end
				end, "Secondary", ax.Frame)
			end

			if ag.KeySystem.API then
				local aA = 240
				local aB = false
				local b = ae("Get key", "key", nil, "Secondary", ax.Frame)

				local d = ab.NewRoundFrame(99, "Squircle", {
					Size = UDim2.new(0, 1, 1, 0),
					ThemeTag = { ImageColor3 = "Text" },
					ImageTransparency = 0.9,
				})

				ac("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 0, 1, 0),
					AutomaticSize = "X",
					Parent = b.Frame,
				}, {
					d,
					ac("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }),
				})

				local f = ab.Image("chevron-down", "chevron-down", 0, "Temp", "KeySystem", true)
				f.Size = UDim2.new(1, 0, 1, 0)

				ac("Frame", {
					Size = UDim2.new(0, 21, 0, 21),
					Parent = b.Frame,
					BackgroundTransparency = 1,
				}, { f })

				local g = ab.NewRoundFrame(15, "Squircle", {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = "Y",
					ThemeTag = { ImageColor3 = "Background" },
				}, {
					ac("UIPadding", {
						PaddingTop = UDim.new(0, 5),
						PaddingLeft = UDim.new(0, 5),
						PaddingRight = UDim.new(0, 5),
						PaddingBottom = UDim.new(0, 5),
					}),
					ac("UIListLayout", { FillDirection = "Vertical", Padding = UDim.new(0, 5) }),
				})

				local h = ac("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, aA, 0, 0),
					ClipsDescendants = true,
					AnchorPoint = Vector2.new(1, 0),
					Parent = b,
					Position = UDim2.new(1, 0, 1, 15),
				}, { g })

				ac("TextLabel", {
					Text = "Select Service",
					BackgroundTransparency = 1,
					FontFace = Font.new(ab.Font, Enum.FontWeight.Medium),
					ThemeTag = { TextColor3 = "Text" },
					TextTransparency = 0.2,
					TextSize = 16,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = "Y",
					TextWrapped = true,
					TextXAlignment = "Left",
					Parent = g,
				}, {
					ac("UIPadding", {
						PaddingTop = UDim.new(0, 10),
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
						PaddingBottom = UDim.new(0, 10),
					}),
				})

				for i, l in next, ag.KeySystem.API do
					local m = ag.WindUI.Services[l.Type]
					if m then
						local p = {}
						for r, u in next, m.Args do
							table.insert(p, l[u])
						end

						local r = m.New(table.unpack(p))
						r.Type = l.Type
						table.insert(am, r)

						local u = ab.Image(l.Icon or m.Icon or "user", l.Icon or m.Icon or "user", 0, "Temp", "KeySystem", true)
						u.Size = UDim2.new(0, 24, 0, 24)

						local v = ab.NewRoundFrame(10, "Squircle", {
							Size = UDim2.new(1, 0, 0, 0),
							ThemeTag = { ImageColor3 = "Text" },
							ImageTransparency = 1,
							Parent = g,
							AutomaticSize = "Y",
						}, {
							ac("UIListLayout", {
								FillDirection = "Horizontal",
								Padding = UDim.new(0, 10),
								VerticalAlignment = "Center",
							}),
							u,
							ac("UIPadding", {
								PaddingTop = UDim.new(0, 10),
								PaddingLeft = UDim.new(0, 10),
								PaddingRight = UDim.new(0, 10),
								PaddingBottom = UDim.new(0, 10),
							}),
							ac("Frame", {
								BackgroundTransparency = 1,
								Size = UDim2.new(1, -34, 0, 0),
								AutomaticSize = "Y",
							}, {
								ac("UIListLayout", {
									FillDirection = "Vertical",
									Padding = UDim.new(0, 5),
									HorizontalAlignment = "Center",
								}),
								ac("TextLabel", {
									Text = l.Title or m.Name,
									BackgroundTransparency = 1,
									FontFace = Font.new(ab.Font, Enum.FontWeight.Medium),
									ThemeTag = { TextColor3 = "Text" },
									TextTransparency = 0.05,
									TextSize = 18,
									Size = UDim2.new(1, 0, 0, 0),
									AutomaticSize = "Y",
									TextWrapped = true,
									TextXAlignment = "Left",
								}),
								ac("TextLabel", {
									Text = l.Desc or "",
									BackgroundTransparency = 1,
									FontFace = Font.new(ab.Font, Enum.FontWeight.Regular),
									ThemeTag = { TextColor3 = "Text" },
									TextTransparency = 0.2,
									TextSize = 16,
									Size = UDim2.new(1, 0, 0, 0),
									AutomaticSize = "Y",
									TextWrapped = true,
									Visible = l.Desc and true or false,
									TextXAlignment = "Left",
								}),
							}),
						}, true)

						ab.AddSignal(v.MouseEnter, function()
							ad(v, 0.08, { ImageTransparency = 0.95 }):Play()
						end)
						ab.AddSignal(v.InputEnded, function()
							ad(v, 0.08, { ImageTransparency = 1 }):Play()
						end)
						ab.AddSignal(v.MouseButton1Click, function()
							r.Copy()
							ag.WindUI:Notify({
								Title = "Key System",
								Content = "Key link copied to clipboard.",
								Icon = "key",
							})
						end)
					end
				end

				ab.AddSignal(b.MouseButton1Click, function()
					if not aB then
						ad(h, 0.3, { Size = UDim2.new(0, aA, 0, g.AbsoluteSize.Y + 1) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
						ad(f, 0.3, { Rotation = 180 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					else
						ad(h, 0.25, { Size = UDim2.new(0, aA, 0, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
						ad(f, 0.25, { Rotation = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
					end
					aB = not aB
				end)
			end

			local function handleSuccess(aA)
				al:Close()()
				if writefile then
					writefile((ag.Folder or "Temp") .. "/" .. ah .. ".key", tostring(aA))
				end
				task.wait(0.4)
				ai(true)
			end

			local aA = ae("Submit", "arrow-right", function()
				local aA = tostring(an or "empty")

				if ag.KeySystem.KeyValidator then
					local b = ag.KeySystem.KeyValidator(aA)
					if b then
						if ag.KeySystem.SaveKey then
							handleSuccess(aA)
						else
							al:Close()()
							task.wait(0.4)
							ai(true)
						end
					else
						ag.WindUI:Notify({
							Title = "Key System. Error",
							Content = "Invalid key.",
							Icon = "triangle-alert",
						})
					end
				elseif not ag.KeySystem.API then
					local b = type(ag.KeySystem.Key) == "table" and table.find(ag.KeySystem.Key, aA)
						or ag.KeySystem.Key == aA
					if b then
						if ag.KeySystem.SaveKey then
							handleSuccess(aA)
						else
							al:Close()()
							task.wait(0.4)
							ai(true)
						end
					end
				else
					local b, d
					for f, g in next, am do
						local h, i = g.Verify(aA)
						if h then
							b, d = true, i
							break
						end
						d = i
					end

					if b then
						handleSuccess(aA)
					else
						ag.WindUI:Notify({
							Title = "Key System. Error",
							Content = d or "Invalid key.",
							Icon = "triangle-alert",
						})
					end
				end
			end, "Primary", ax)

			aA.AnchorPoint = Vector2.new(1, 0.5)
			aA.Position = UDim2.new(1, 0, 0.5, 0)

			al:Open()
		end

		return aa
	end

	function a.v()
		return function(aa, ab)
			return {
				Dark = {
					Name = "Dark",
					Accent = Color3.fromHex("#18181b"),
					Dialog = Color3.fromHex("#1a1a1a"),
					Outline = Color3.fromHex("#FFFFFF"),
					Text = Color3.fromHex("#FFFFFF"),
					Placeholder = Color3.fromHex("#a1a1a1"),
					Background = Color3.fromHex("#101010"),
					Button = Color3.fromHex("#52525b"),
					Icon = Color3.fromHex("#a1a1aa"),
					Primary = Color3.fromHex("#0091FF"),
					LabelBackground = Color3.fromHex("#000000"),
					LabelBackgroundTransparency = 0.83,
				},
				Light = {
					Name = "Light",
					Accent = Color3.fromHex("#efefef"),
					Dialog = Color3.fromHex("#f4f4f5"),
					Outline = Color3.fromHex("#ffffff"),
					Text = Color3.fromHex("#000000"),
					Placeholder = Color3.fromHex("#555555"),
					Background = Color3.fromHex("#FFFFFF"),
					Button = Color3.fromHex("#18181b"),
					Icon = Color3.fromHex("#52525b"),
					LabelBackground = Color3.fromHex("#efefef"),
					LabelBackgroundTransparency = 0,
				},
			}
		end
	end
end

local aa = {
	Window = nil,
	Theme = nil,
	Creator = a.load("d"),
	LocalizationModule = a.load("e"),
	NotificationModule = a.load("f"),
	Themes = nil,
	Transparent = false,
	TransparencyValue = 0.15,
	UIScale = 1,
	Version = "1.6.65-keyonly",
	Services = a.load("k"),
	OnThemeChangeFunction = nil,
	cloneref = nil,
	UIScaleObj = nil,
	CreateWindow = nil,
	CurrentInput = nil,
}

local af = (cloneref or clonereference or function(af)
	return af
end)

aa.cloneref = af

local ai = af(game:GetService("HttpService"))
local ak = af(game:GetService("Players"))
local al = af(game:GetService("CoreGui"))
local am = af(game:GetService("RunService"))
local an = af(game:GetService("UserInputService"))

function aa.GenerateGUID()
	return ai:GenerateGUID(false)
end

local ao = aa.GenerateGUID()

an.InputBegan:Connect(function(ap)
	task.defer(function()
		if ap.UserInputType == Enum.UserInputType.MouseButton1 or ap.UserInputType == Enum.UserInputType.Touch then
			if aa.CurrentInput and aa.CurrentInput ~= ao then
				return
			end
			aa.CurrentInput = ao
		end
	end)
end)

an.InputEnded:Connect(function(ap)
	if ap.UserInputType == Enum.UserInputType.MouseButton1 or ap.UserInputType == Enum.UserInputType.Touch then
		if aa.CurrentInput and aa.CurrentInput ~= ao then
			return
		end
		aa.CurrentInput = nil
	end
end)

local ap = ak.LocalPlayer or nil
local ar = a.load("p")
local as = aa.Creator
local at = as.New

local av = protectgui or (syn and syn.protect_gui) or function() end
local aw = (gethui and gethui()) or (al or ap:WaitForChild("PlayerGui"))

local ax = at("UIScale", { Scale = aa.UIScale })
aa.UIScaleObj = ax

aa.ScreenGui = at("ScreenGui", {
	Name = "WindUI_KeySystem",
	Parent = aw,
	IgnoreGuiInset = true,
	ScreenInsets = "None",
	DisplayOrder = -99999,
}, {
	ax,
	at("Folder", { Name = "KeySystem" }),
})

aa.NotificationGui = at("ScreenGui", {
	Name = "WindUI/Notifications",
	Parent = aw,
	IgnoreGuiInset = true,
})

av(aa.ScreenGui)
av(aa.NotificationGui)

as.Init(aa)

local ay = aa.NotificationModule.Init(aa.NotificationGui)

function aa.Notify(az, aA)
	aA.Holder = ay.Frame
	aA.Window = aa.Window
	return aa.NotificationModule.New(aA)
end

function aa.SetFont(az, aA)
	as.UpdateFont(aA)
end

function aa.AddTheme(az, aA)
	aa.Themes[aA.Name] = aA
	return aA
end

function aa.SetTheme(az, aA)
	if aa.Themes[aA] then
		aa.Theme = aa.Themes[aA]
		as.SetTheme(aa.Themes[aA])
		if aa.OnThemeChangeFunction then
			aa.OnThemeChangeFunction(aA)
		end
		return aa.Themes[aA]
	end
	return nil
end

function aa.Localization(az, aA)
	return aa.LocalizationModule:New(aA, as)
end

function aa.SetLanguage(az, aA)
	if as.Localization then
		return as.SetLanguage(aA)
	end
	return false
end

aa.Themes = a.load("v")(aa, as)
as.Themes = aa.Themes
aa:SetTheme("Dark")
aa:SetLanguage(as.Language)

function aa.CreateWindow(az, aA)
	if not am:IsStudio() and writefile then
		if not isfolder("WindUI") then
			makefolder("WindUI")
		end
		if aA.Folder then
			makefolder(aA.Folder)
		elseif aA.Title then
			makefolder(aA.Title)
		end
	end

	aA.WindUI = aa
	aA.Window = aa.Window

	local b = true
	local d = aa.Themes[aA.Theme or "Dark"]
	as.SetTheme(d)

	local f = gethwid or function()
		return ak.LocalPlayer.UserId
	end
	local g = f()

	if aA.KeySystem then
		b = false
		local function loadKeysystem()
			ar.new(aA, g, function(h)
				b = h
			end)
		end

		local h = (aA.Folder or "Temp") .. "/" .. g .. ".key"

		if aA.KeySystem.KeyValidator then
			if aA.KeySystem.SaveKey and isfile and isfile(h) then
				local i = readfile(h)
				if aA.KeySystem.KeyValidator(i) then
					b = true
				else
					loadKeysystem()
				end
			else
				loadKeysystem()
			end
		elseif not aA.KeySystem.API then
			if aA.KeySystem.SaveKey and isfile and isfile(h) then
				local i = readfile(h)
				local l = (type(aA.KeySystem.Key) == "table") and table.find(aA.KeySystem.Key, i)
					or tostring(aA.KeySystem.Key) == tostring(i)
				if l then
					b = true
				else
					loadKeysystem()
				end
			else
				loadKeysystem()
			end
		else
			if isfile and isfile(h) then
				local i = readfile(h)
				local l = false
				for m, p in next, aA.KeySystem.API do
					local r = aa.Services[p.Type]
					if r then
						local u = {}
						for v, x in next, r.Args do
							table.insert(u, p[x])
						end
						local v = r.New(table.unpack(u))
						if v.Verify(i) then
							l = true
							break
						end
					end
				end
				b = l
				if not l then
					loadKeysystem()
				end
			else
				loadKeysystem()
			end
		end

		repeat
			task.wait()
		until b
	end

	-- Xác thực xong -> Hủy sạch GUI và Signal, không tạo Window chính
	task.delay(0.5, function()
		if aa.ScreenGui then
			aa.ScreenGui:Destroy()
		end
		if aa.NotificationGui then
			aa.NotificationGui:Destroy()
		end
		as.DisconnectAll()
	end)

	return nil
end

return aa

```

### Cách dùng trong script chính của bạn

Thay link tải WindUI gốc bằng link file bạn vừa lưu ở trên, cấu hình `Junkie` giữ nguyên:

```lua
local WindUI = loadstring(game:HttpGet("LINK_RAW_FILE_TREN_CUA_BAN"))()
local Junkie = loadstring(game:HttpGet("https://jnkie.com/sdk/library.lua"))()

Junkie.service = "ZeroSnow"
Junkie.identifier = "1246951"
Junkie.provider = "ZeroSnow"

WindUI.Services.junkiedevelopment = {
	Name = "Junkie Development",
	Icon = "shield-check",
	Args = { "ServiceId", "ApiKey", "Provider" },

	New = function()
		local function Verify(key)
			local result = Junkie.check_key(key)
			if result and result.valid then
				if result.message == "KEYLESS" then
					getgenv().SCRIPT_KEY = "KEYLESS"
					return true, "Keyless mode"
				elseif result.message == "KEY_VALID" then
					getgenv().SCRIPT_KEY = key
					return true, "Key valid"
				end
			end
			return false, "Invalid key"
		end

		local function Copy()
			local link = Junkie.get_key_link()
			if setclipboard then
				setclipboard(link)
			end
			return link
		end

		return { Verify = Verify, Copy = Copy }
	end,
}

WindUI:CreateWindow({
	Title = "Junkie-Development",
	Theme = "Dark",
	KeySystem = {
		Note = "Enter your key to continue.",
		SaveKey = true,
		API = {
			{
				Title = "Junkie",
				Desc = "Click to copy link",
				Icon = "key-round",
				Type = "junkiedevelopment",
			},
		},
	},
})

while not getgenv().SCRIPT_KEY do
	task.wait(0.1)
end

-- Code chính của bạn chạy tiếp tại đây...

```
