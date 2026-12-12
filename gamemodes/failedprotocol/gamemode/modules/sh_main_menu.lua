if SERVER then return end

local MainMenu
EscMenuOpen = false
local CloseCustomMenu = function() end

local LogoMat = Material("failedprotocol/logo.png", "smooth noclamp")

local GRADIENT_LEFT = Material("vgui/gradient-l", "smooth")
local GRADIENT_RIGHT = Material("vgui/gradient-r", "smooth")

local COLORS = {
	Background = Color(8, 9, 10, 248),
	Panel      = Color(15, 17, 19, 235),
	Button     = Color(20, 22, 27),
	ButtonHover= Color(35, 37, 41),
	Text       = Color(238, 240, 244),
	SubText    = Color(135, 140, 150),
	Border     = Color(255, 255, 255, 8),
	Accent     = Color(0, 195, 255),
	AccentSoft = Color(0, 195, 255, 55),
	AccentGlow = Color(0, 255, 255, 24),
	Danger     = Color(210, 72, 72),
	DangerSoft = Color(210, 72, 72, 65),
	DangerGlow = Color(210, 72, 72, 28)
}

local function ResolveMenuTrack()
	local tracks = AMBIENT and AMBIENT.GetMenuTracks and AMBIENT.GetMenuTracks() or nil
	if tracks and CUR_MENU_TRACK and tracks[CUR_MENU_TRACK] then
		return tracks[CUR_MENU_TRACK]
	end
	if tracks and AMBIENT and AMBIENT.SOUND then
		for _, track in ipairs(tracks) do
			if track.path == AMBIENT.SOUND then
				return track
			end
		end
	end
	return nil
end

local function GetCurrentTrackTitle()
	if AMBIENT and AMBIENT.GetCurrentTrackName then
		return AMBIENT.GetCurrentTrackName()
	end
	local track = ResolveMenuTrack()
	if track and track.name then
		return track.name
	end
	if AMBIENT and isstring(AMBIENT.SOUND) and AMBIENT.SOUND ~= "" then
		return string.StripExtension(string.GetFileFromFilename(AMBIENT.SOUND))
	end
	return "Нет активного трека"
end

local function DrawGradientRect(mat, x, y, w, h, color)
	if w <= 0 or h <= 0 then return end
	surface.SetDrawColor(color.r, color.g, color.b, color.a)
	surface.SetMaterial(mat)
	surface.DrawTexturedRect(x, y, w, h)
end

local function SampleBandEnergy(fft, i, totalBars)
	local t0 = (i - 1) / totalBars
	local t1 = i / totalBars
	local b0 = math.Clamp(math.floor(math.pow(80, t0)) + 1, 1, 96)
	local b1 = math.Clamp(math.floor(math.pow(80, t1)) + 1, b0, 96)

	local sum = 0
	local peak = 0
	local count = 0
	for b = b0, b1 do
		local v = fft[b] or 0
		sum = sum + v
		if v > peak then
			peak = v
		end
		count = count + 1
	end

	local avg = count > 0 and (sum / count) or 0
	return avg * 0.45 + peak * 0.55
end

local function isSpec()
	return LocalPlayer():FPTeam() == TEAM_SPEC
end

local function OpenCustomMenu()
	if isSpec() then
		AMBIENT.Remove()

		local num = CUR_MENU_TRACK
		repeat
			num = FPRandom(#MENU_TRACKS)
		until CUR_MENU_TRACK != num
		CUR_MENU_TRACK = num
		AMBIENT.Restart( MENU_TRACKS[num].path )
	end

	if IsValid(MainMenu) then
		MainMenu:Remove()
	end

	EscMenuOpen = true

	local sw, sh = ScrW(), ScrH()
	local marginX = math.Clamp(sw * 0.045, 40, 90)
	local panelW = math.Clamp(sw * 0.24, 340, 420)
	local logoSize = .75
	local logoH = 128 * logoSize
	local logoW = logoH * (593 / 128)
	if logoW > sw - marginX * 2 then
		logoW = sw - marginX * 2
		logoH = math.Round(logoW * (128 / 593))
	end
	local logoY = math.Clamp(sh * 0.065, 36, 75)
	local panelY = logoY + logoH + 28
	local btnCount = 4
	local btnH = 52
	local btnGap = 10
	local panelH = btnCount * btnH + (btnCount - 1) * btnGap + 36

	local eqBarCount = 32
	local eqH = 42
	local eqGap = 3
	local eqW = panelW
	local eqY = sh - marginX * 0.7 - eqH
	local trackLabelY = eqY - 18
	local eqBars = {}
	local eqPeaks = {}
	for i = 1, eqBarCount do
		eqBars[i] = 0
		eqPeaks[i] = 0
	end
	local fftTable = {}

	MainMenu = vgui.Create("DFrame")
	MainMenu:SetSize(sw, sh)
	MainMenu:SetPos(0, 0)
	MainMenu:SetTitle("")
	MainMenu:SetDraggable(false)
	MainMenu:ShowCloseButton(false)
	MainMenu:MakePopup()

	MainMenu.Paint = function(self, w, h)
		draw.RoundedBox(0, 0, 0, w, h, COLORS.Background)

		surface.SetDrawColor(COLORS.Accent.r, COLORS.Accent.g, COLORS.Accent.b, 35)
		surface.DrawRect(0, 0, w, 2)

		if LogoMat and not LogoMat:IsError() then
			surface.SetDrawColor(255, 255, 255, 255)
			surface.SetMaterial(LogoMat)
			surface.DrawTexturedRect(marginX, logoY, logoW, logoH)
		end

		surface.SetDrawColor(255, 255, 255, 10)
		surface.DrawRect(marginX, panelY + panelH + 18, panelW, 1)

		draw.SimpleText(
			"ESC — ЗАКРЫТЬ МЕНЮ",
			"DermaDefault",
			marginX,
			panelY + panelH + 34,
			COLORS.SubText,
			TEXT_ALIGN_LEFT,
			TEXT_ALIGN_CENTER
		)

		if isSpec() then
			local track = ResolveMenuTrack()
			local activeChannel = AMBIENT and AMBIENT.CHANNEL
			local isPlaying = activeChannel ~= nil and activeChannel:IsValid() and activeChannel:GetState() == GMOD_CHANNEL_PLAYING
			local matchesMenuTrack = track == nil or (AMBIENT and AMBIENT.SOUND == track.path)

			if isPlaying and matchesMenuTrack then
				activeChannel:FFT(fftTable, FFT_256)
			else
				isPlaying = false
			end

			local trackCaption = GetCurrentTrackTitle()

			draw.SimpleText(
				string.upper(trackCaption),
				"DermaDefaultBold",
				marginX,
				trackLabelY,
				isPlaying and COLORS.Text or COLORS.SubText,
				TEXT_ALIGN_LEFT,
				TEXT_ALIGN_CENTER
			)

			local barW = (eqW - eqGap * (eqBarCount - 1)) / eqBarCount
			local drawW = math.max(1, math.floor(barW))
			local dt = FrameTime()
			local ct = CurTime()

			for i = 1, eqBarCount do
				local targetVal = 0
				if isPlaying then
					local raw = SampleBandEnergy(fftTable, i, eqBarCount)
					local freqBoost = 1 + (i / eqBarCount) * 0.55
					local ripple = 0.92 + 0.08 * math.sin(ct * 11 + i * 0.65)
					targetVal = math.Clamp(math.pow(raw * 4.6 * freqBoost, 0.72) * ripple, 0.05, 1)
				end

				local speed = targetVal > eqBars[i] and 28 or 14
				eqBars[i] = Lerp(math.Clamp(dt * speed, 0, 1), eqBars[i], targetVal)

				if eqBars[i] >= eqPeaks[i] then
					eqPeaks[i] = eqBars[i]
				else
					eqPeaks[i] = math.max(eqBars[i], eqPeaks[i] - dt * (isPlaying and 0.65 or 1.2))
				end

				local bh = math.max(2, math.Round(eqBars[i] * eqH))
				local bx = math.Round(marginX + (i - 1) * (barW + eqGap))
				local by = eqY + eqH - bh

				surface.SetDrawColor( color_white )
				surface.DrawRect(bx, by, drawW, bh)
			end
		end

		draw.SimpleText(
			"v0.0.1 ALPHA TESTING",
			"DermaDefault",
			w - marginX * 0.5,
			h - 26,
			COLORS.SubText,
			TEXT_ALIGN_RIGHT,
			TEXT_ALIGN_CENTER
		)
	end

	local MenuPanel = vgui.Create("DPanel", MainMenu)
	MenuPanel:SetSize(panelW, panelH)
	MenuPanel:SetPos(marginX, panelY)

	MenuPanel.Paint = function(self, w, h)
		--[[draw.RoundedBox(0, 0, 0, w, h, COLORS.Panel)

		surface.SetDrawColor(COLORS.Border)
		surface.DrawOutlinedRect(0, 0, w, h, 1)]]
	end

	local function CreateMenuButton(parent, text, y, callback, danger)
		local Button = vgui.Create("DButton", parent)
		Button:SetSize(panelW, btnH)
		Button:SetPos(0, y)
		Button:SetText("")
		Button.HoverProgress = 0

		Button.Paint = function(self, w, h)
			local hovered = self:IsHovered()
			local target = hovered and 1 or 0
			self.HoverProgress = Lerp(FrameTime() * 14, self.HoverProgress, target)
			local p = self.HoverProgress

			local baseCol = COLORS.Button
			local hoverCol = danger and Color(46, 25, 28, 255) or COLORS.ButtonHover
			local bg = Color(
				Lerp(p, baseCol.r, hoverCol.r),
				Lerp(p, baseCol.g, hoverCol.g),
				Lerp(p, baseCol.b, hoverCol.b),
				255
			)

			draw.RoundedBox(0, 0, 0, w, h, bg)

			if p > 0.01 then
				local gradCol = danger and COLORS.DangerGlow or COLORS.AccentGlow
				local accentCol = danger and COLORS.Danger or COLORS.Accent
				local softCol = danger and COLORS.DangerSoft or COLORS.AccentSoft

				DrawGradientRect(
					GRADIENT_LEFT,
					0,
					0,
					w * (0.55 + 0.35 * p),
					h,
					Color(gradCol.r, gradCol.g, gradCol.b, math.Round(gradCol.a * p))
				)

				surface.SetDrawColor(accentCol.r, accentCol.g, accentCol.b, math.Round(255 * p))
				surface.DrawRect(0, 0, 3, h)
			end

			local textOffset = 20 + math.Round(6 * p)
			local textCol = danger and hovered and Color(255, 130, 130) or COLORS.Text

			draw.SimpleText(
				text,
				"DermaDefaultBold",
				textOffset,
				h * 0.5,
				textCol,
				TEXT_ALIGN_LEFT,
				TEXT_ALIGN_CENTER
			)

			local arrowAlpha = math.Round(Lerp(p, 135, 255))
			local arrowCol = hovered and (danger and COLORS.Danger or COLORS.Accent) or Color(145, 150, 160, arrowAlpha)
		end

		Button.DoClick = callback
		return Button
	end

	local startY = 18
	local stepY = btnH + btnGap

	CreateMenuButton(
		MenuPanel,
		"ИГРАТЬ",
		startY,
		function()
			CloseCustomMenu()
		end
	)

	CreateMenuButton(
		MenuPanel,
		"НАСТРОЙКИ",
		startY + stepY,
		function()
			CloseCustomMenu()
			timer.Simple(FrameTime()*2, function()
				RunConsoleCommand("gamemenucommand", "openingamemenu")
				RunConsoleCommand("gamemenucommand", "openoptionsdialog")
			end)
		end
	)

	CreateMenuButton(
		MenuPanel,
		"ОТКРЫТЬ СЕРВЕРНЫЙ СПИСОК",
		startY + stepY * 2,
		function()
			CloseCustomMenu()
			timer.Simple(FrameTime()*2, function()
				RunConsoleCommand("gamemenucommand", "openingamemenu")
				RunConsoleCommand("gamemenucommand", "openserverbrowser")
			end)
		end
	)

	CreateMenuButton(
		MenuPanel,
		"ОТКЛЮЧИТЬСЯ",
		startY + stepY * 3,
		function()
			CloseCustomMenu()
			timer.Simple(FrameTime()*2, function()
				RunConsoleCommand("disconnect")
			end)
		end,
		true
	)
end

function CloseCustomMenu()
	if IsValid(MainMenu) then
		MainMenu:Remove()
	end

	if isSpec() then
		AMBIENT.Remove()
	end

	EscMenuOpen = false
end

hook.Add("OnPauseMenuShow", "CustomPauseMenu", function()
	if EscMenuOpen then
		CloseCustomMenu()
		return false
	end

	OpenCustomMenu()
	return false
end)

hook.Add("ShutDown", "CustomPauseMenuShutdown", function()
	if IsValid(MainMenu) then
		MainMenu:Remove()
	end
end)