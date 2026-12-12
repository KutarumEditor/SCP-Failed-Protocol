AMBIENT = AMBIENT or {
	CHANNEL = nil,
	SOUND = nil,
	BAN = 0,
	VOLUME = .5
}

function AMBIENT.Restart( name )
	AMBIENT.Remove()
	local name = name or "sound/scpfp/ambience/"..FPRandom( 1, 5 )..".mp3"
	AMBIENT.SOUND = name
	sound.PlayFile( name, "", function( station, errCode, errStr )
		if ( IsValid( station ) ) then
			station:Play()

			AMBIENT.CHANNEL = station
		else
			print( "Error playing ambience!", errCode, errStr )
		end
	end )
end

function AMBIENT.Pause()
	if AMBIENT.CHANNEL != nil and AMBIENT.CHANNEL:IsValid() then
		AMBIENT.CHANNEL:Pause()
	end
end

function AMBIENT.Start()
	if AMBIENT.CHANNEL != nil and AMBIENT.CHANNEL:IsValid() then
		AMBIENT.CHANNEL:Play()
	end
end

function AMBIENT.Stop()
	if AMBIENT.CHANNEL != nil and AMBIENT.CHANNEL:IsValid() then
		AMBIENT.CHANNEL:Stop()
	end
end

function AMBIENT.Remove()
	if AMBIENT.CHANNEL != nil and AMBIENT.CHANNEL:IsValid() then
		AMBIENT.CHANNEL:Stop()
		AMBIENT.CHANNEL = nil
	end
end

function AMBIENT.Ban( time )
	AMBIENT.BAN = CurTime() + time
end

function AMBIENT.SetVolume( volume )
	AMBIENT.VOLUME = volume
end

CUR_MENU_TRACK = 0
MENU_TRACKS = {
	{
		path = "sound/scpfp/ambience/menu_music/melancholy_extended.mp3",
		name = "Jacek 'Fragik' Rogal - Melancholy (Extended version)"
	},
	{
		path = "sound/scpfp/ambience/menu_music/chaos_main_menu_mashup.mp3",
		name = "8Bit Productions - Chaos Insurgency Spawn + Main Menu (Mashup)"
	},
	{
		path = "sound/scpfp/ambience/menu_music/scp_foundation_main_theme.mp3",
		name = "Ajoura - SCP Foundation Main Theme"
	},
}

function AMBIENT.GetMenuTracks()
	return MENU_TRACKS
end

function AMBIENT.GetCurrentTrackName()
	if CUR_MENU_TRACK and MENU_TRACKS[CUR_MENU_TRACK] and MENU_TRACKS[CUR_MENU_TRACK].name then
		return MENU_TRACKS[CUR_MENU_TRACK].name
	end
	
	if AMBIENT.SOUND then
		for _, track in ipairs(MENU_TRACKS) do
			if track.path == AMBIENT.SOUND then
				return track.name
			end
		end
		if AMBIENT.SOUND == "sound/scpfp/ambience/spectator_theme.mp3" then
			return "Spectator Theme"
		end
		return string.StripExtension(string.GetFileFromFilename(AMBIENT.SOUND))
	end

	return "No active track"
end

local checkTime = 0
local ambThinkDelay = 3
hook.Add( "Think", "FPAmbience", function()
	local ct = CurTime()
	if checkTime <= ct then
		if AMBIENT.CHANNEL == nil or not AMBIENT.CHANNEL:IsValid() or AMBIENT.CHANNEL:GetState() == 0 then
			if AMBIENT.CHANNEL != nil and AMBIENT.CHANNEL:IsValid() and math.floor( AMBIENT.CHANNEL:GetLength() ) <= math.ceil( AMBIENT.TIME ) then
				AMBIENT.SOUND = nil
			end

			if ct > AMBIENT.BAN then
				
				if LocalPlayer():FPTeam() == TEAM_SPEC then
					if !MENU_CLOSED or EscMenuOpen then
						local num = CUR_MENU_TRACK
						repeat
							num = FPRandom(#MENU_TRACKS)
						until CUR_MENU_TRACK != num
						CUR_MENU_TRACK = num
						AMBIENT.Restart( MENU_TRACKS[num].path )
					else
						AMBIENT.Restart( "sound/scpfp/ambience/spectator_theme.mp3" )
					end
				else
					AMBIENT.Restart()
				end
			end

			checkTime = ct + ambThinkDelay
		elseif AMBIENT.CHANNEL:IsValid() and AMBIENT.CHANNEL:GetState() != 0 then
			AMBIENT.CHANNEL:SetVolume( AMBIENT.VOLUME )
			AMBIENT.TIME = AMBIENT.CHANNEL:GetTime()
		end
	end
end )