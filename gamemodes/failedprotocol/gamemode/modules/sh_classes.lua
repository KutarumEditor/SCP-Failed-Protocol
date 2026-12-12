SPAWNGROUPS = {
	["classd"] = {
		weight = 40,
		spawn = CLASSD_SPAWN,
		roundtype = "default",
	},
	["personnel"] = {
		weight = 25,
		spawn = SCI_SPAWN,
		roundtype = "default",
	},
	["security"] = {
		weight = 25,
		spawn = SD_SPAWN,
		roundtype = "default",
	},

	-- Support

	["ntf"] = {
		weight = 60,
		spawn = MTF_SPAWN,
		roundtype = "default",
		support = true,
		maxplayers = 5,
		max = 2,
		check = function()
			local next_mtf = ROUNDPROP.Get( "next_mtf" )

			return next_mtf == nil or next_mtf <= 0
		end,
		callback = function( plys )
			ROUNDPROP.Set( "next_mtf", 2 )

			for i, ply in ipairs( plys ) do
				net.Ping( "MTFSpawn", nil, ply )
			end

			TIMERS.Create( "NTFAnnounce", 7, function()
				PA.Play( "scpfp/public_announcements/epsilon11_arrival.wav", "epsilon11" )

				local scps = SCPCount()
				if scps > 0 and scps < 4 then
					PA.Play( "scpfp/public_announcements/"..scps.."_scp.wav", "scp"..scps )
				else
					PA.Play( "scpfp/public_announcements/intercom_end.wav", "" )
				end
			end )
		end
	},
	["goc"] = {
		weight = 40,
		spawn = CI_SPAWN,
		roundtype = "default",
		support = true,
		maxplayers = 4,
		max = 1,
		check = function()
			local next_mtf = ROUNDPROP.Get( "next_mtf" )

			return next_mtf != nil and next_mtf > 0
		end,
		callback = function( plys )
			--[[TIMERS.Create( "GOCAnnounce", 7, function()
				PA.Play( "scpfp/public_announcements/goc.wav", "epsilon11" )

				local scps = SCPCount()
				if scps > 0 and scps < 4 then
					PA.Play( "scpfp/public_announcements/"..scps.."_scp.wav", "scp"..scps )
				else
					PA.Play( "scpfp/public_announcements/intercom_end.wav" )
				end
			end )]]

			for i, ply in ipairs( plys ) do
				net.Ping( "GOCSpawn", nil, ply )
			end

			local next_mtf = ROUNDPROP.Get( "next_mtf" )
			if next_mtf != nil then
				ROUNDPROP.Set( "next_mtf", ROUNDPROP.Get( "next_mtf" ) - 1 )
			end
		end
	},
	["gru"] = {
		weight = 40,
		spawn = CI_SPAWN,
		roundtype = "default",
		support = true,
		maxplayers = 4,
		max = 1,
		check = function()
			return false
		end,
		callback = function( plys )
			if ROUNDPROP.Get( "next_mtf" ) == nil then
				ROUNDPROP.Set( "next_mtf", 0 )
			end
			ROUNDPROP.Set( "next_mtf", ROUNDPROP.Get( "next_mtf" ) - 1 )
			ROUNDPROP.Set( "gru_arrived", true )
			SetNextSupport( "spear" )

			for i, ply in ipairs( plys ) do
				net.Ping( "GRUSpawn", nil, ply )
			end

			TIMERS.Create( "GRUAnnounce", 9, function()
				PA.Play( "scpfp/public_announcements/goi.wav", "goi" )
			end )
		end
	},
	["spear"] = {
		weight = 40,
		spawn = CI_SPAWN,
		roundtype = "default",
		support = true,
		maxplayers = 4,
		max = 1,
		check = function()
			return ROUNDPROP.Set( "gru_arrived" ) == true
		end,
		callback = function( plys )
			TIMERS.Create( "SPEARAnnounce", 7, function()
				PA.Play( "scpfp/public_announcements/goi.wav", "goi" )
			end )

			for i, ply in ipairs( plys ) do
				net.Ping( "SPEARSpawn", nil, ply )
			end

			local next_mtf = ROUNDPROP.Get( "next_mtf" )
			if next_mtf != nil then
				ROUNDPROP.Set( "next_mtf", ROUNDPROP.Get( "next_mtf" ) - 1 )
			end
		end
	},
	["ci"] = {
		weight = 40,
		spawn = CI_SPAWN,
		roundtype = "default",
		support = true,
		maxplayers = 6,
		max = 1,
		check = function()
			local next_mtf = ROUNDPROP.Get( "next_mtf" )

			return next_mtf != nil and next_mtf > 0
		end,
		callback = function( plys )
			TIMERS.Create( "CIAnnounce", 11.53, function()
				PA.Play( "scpfp/public_announcements/goi.wav", "goi" )
			end )

			for i, ply in ipairs( plys ) do
				net.Ping( "CISpawn", nil, ply )
			end

			local next_mtf = ROUNDPROP.Get( "next_mtf" )
			if next_mtf != nil then
				ROUNDPROP.Set( "next_mtf", ROUNDPROP.Get( "next_mtf" ) - 1 )
			end
		end
	},
	["sh"] = {
		weight = 40,
		spawn = CI_SPAWN,
		roundtype = "default",
		support = true,
		maxplayers = 5,
		max = 1,
		check = function()
			local next_mtf = ROUNDPROP.Get( "next_mtf" )

			return next_mtf != nil and next_mtf > 0
		end,
		callback = function( plys )
			TIMERS.Create( "SHAnnounce", 6.4, function()
				PA.Play( "scpfp/public_announcements/goi.wav", "goi" )
			end )

			for i, ply in ipairs( plys ) do
				net.Ping( "SHSpawn", nil, ply )
			end

			local next_mtf = ROUNDPROP.Get( "next_mtf" )
			if next_mtf != nil then
				ROUNDPROP.Set( "next_mtf", ROUNDPROP.Get( "next_mtf" ) - 1 )
			end
		end
	},
	["cbg"] = {
		weight = 40,
		spawn = CI_SPAWN,
		roundtype = "default",
		support = true,
		maxplayers = 7,
		max = 1,
		check = function()
			local next_mtf = ROUNDPROP.Get( "next_mtf" )

			return next_mtf != nil and next_mtf > 0
		end,
		callback = function( plys )
			TIMERS.Create( "CBGAnnounce", 19.38, function()
				PA.Play( "scpfp/public_announcements/goi.wav", "goi" )
			end )

			for i, ply in ipairs( plys ) do
				net.Ping( "CBGSpawn", nil, ply )
			end

			local next_mtf = ROUNDPROP.Get( "next_mtf" )
			if next_mtf != nil then
				ROUNDPROP.Set( "next_mtf", ROUNDPROP.Get( "next_mtf" ) - 1 )
			end
		end
	},
}

CLASSES = {
	/*["yournamehere"] = {
		team = TEAM_SPEC,
		model = "your/model/path.mdl",
		usehead = true, --sets random head if set to 'true'; to set specific head, write down table where first key is model, and the second one is skin
		max = 999, -- Must be a higher number than 0
		weps = { "first_weapon", "second_weapon" },
		ammo = { ["357"] = 10 },
		helmet = "test_helmet",
		vest = "test_vest",
		inv_slots = 6,
		maxhp = 100,
		hp = 100,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 225,
		jumppower = 175,
		spawn = Vector( 0, 0, 0 ), -- Overrides spawn
		dynamicspawn = true,
		hands_override = "fp_hands",
		callback = function( ply )
			-- something here
		end,
	},*/
	["classd"] = {
		spawngroup = "classd",
		team = TEAM_CLASSD,
		model = "models/kutarum/scpfp/playermodels/classd.mdl",
		usehead = true,
		weps = {},
		ammo = {},
		maxhp = 100,
		hp = 100,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 235,
		jumppower = 175,
		callback = function( ply )
			ply:GeneratePersona( "classd" )
		end,
		tasks = {
			"try_to_unite",
			"escape",
		},
	},
	["guard_pacificator"] = {
		spawngroup = "security",
		team = TEAM_SD,
		model = "models/kutarum/scpfp/playermodels/guard.mdl",
		usehead = true,
		weps = { "fp_melee_baton" },
		ammo = {},
		helmet = "security_cap",
		vest = "security_light_vest",
		maxhp = 100,
		hp = 100,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"guarantee_personnel_safety",
			"escort_personnel",
			"listen_to_supervisor",
		},
	},
	["cispy"] = {
		spawngroup = "security",
		team = TEAM_CI,
		model = "models/kutarum/scpfp/playermodels/guard.mdl",
		usehead = true,
		max = 1,
		weps = { "fp_melee_baton" },
		ammo = {},
		helmet = "security_cap",
		vest = "security_light_vest",
		maxhp = 120,
		hp = 120,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"sabotage",
			"collect_scps",
			"unite_with_the_main_group",
		},
	},
	["guard"] = {
		spawngroup = "security",
		team = TEAM_SD,
		model = "models/kutarum/scpfp/playermodels/guard.mdl",
		usehead = true,
		helmet = "security_light_helmet",
		vest = "security_medium_vest",
		maxhp = 110,
		hp = 110,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"secure_lcz",
			"escort_personnel",
			"listen_to_supervisor",
		},
		callback = function( ply )
			ply:GiveKeycard( "sec" )
		end,
		
	},
	["guard_storm"] = {
		spawngroup = "security",
		team = TEAM_SD,
		model = "models/kutarum/scpfp/playermodels/guard.mdl",
		usehead = true,
		max = 1,
		helmet = "security_heavy_helmet",
		vest = "security_heavy_vest",
		maxhp = 120,
		hp = 120,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"secure_lcz",
			"escort_personnel",
			"listen_to_supervisor",
		},
		callback = function( ply )
			ply:GiveKeycard( "sec" )
		end,
	},
	["researcher"] = {
		spawngroup = "personnel",
		team = TEAM_SCI,
		model = "models/kutarum/scpfp/playermodels/researcher.mdl",
		usehead = true,
		weps = {},
		ammo = {},
		maxhp = 100,
		hp = 100,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"unite_with_security",
			"escape",
		},
		callback = function( ply )
			ply:GiveKeycard( "res" )
		end,
	},
	["gruspy"] = {
		spawngroup = "personnel",
		team = TEAM_GRU,
		model = "models/kutarum/scpfp/playermodels/researcher.mdl",
		usehead = true,
		max = 1,
		weight = 3,
		weps = { "tfa_fp_pm" },
		ammo = {},
		maxhp = 125,
		hp = 125,
		maxstamina = 120,
		stamina = 120,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 235,
		jumppower = 175,
		tasks = {
			"find_amnesiac",
		},
		callback = function( ply )
			ABILITIES.Setup( ply, "gruspycheck" )
			ABILITIES.Setup( ply, "gruspylocate" )

			ply:GiveKeycard( "res" )

			local wep = ply:GetWeapon( "tfa_fp_pm" )

			wep:SetClip1( wep:GetMaxClip1() )
			wep:Attach( "ins2_br_supp" )

			ply:HideHUD( true, true )

			timer.Simple( 3, function()
				ply:HideHUD( false )
			end )
		end,
	},
	["medic"] = {
		spawngroup = "personnel",
		team = TEAM_SCI,
		model = "models/kutarum/scpfp/playermodels/medic.mdl",
		usehead = true,
		weps = {},
		ammo = {},
		maxhp = 100,
		hp = 100,
		maxstamina = 120,
		stamina = 120,
		walkspeed = 135,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 240,
		jumppower = 175,
		tasks = {
			"tend_personnel",
			"unite_with_security",
			"escape",
		},
		callback = function( ply )
			ply:GiveKeycard( "medic" )
		end,
	},
	["researcher_head"] = {
		spawngroup = "personnel",
		team = TEAM_SCI,
		model = "models/kutarum/scpfp/playermodels/head_of_res_dep.mdl",
		usehead = true,
		weps = {},
		ammo = {},
		maxhp = 100,
		hp = 100,
		maxstamina = 100,
		stamina = 100,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 225,
		jumppower = 175,
		tasks = {
			"organize_sci_evacuation",
			"unite_with_security",
			"escape",
		},
		callback = function( ply )
			ply:GiveKeycard( "res" )
		end,
	},

	----------------------------------------------------
	----------------[[ SUPPORT UNITS ]] ----------------
	----------------------------------------------------

	["ntfsoldier"] = {
		spawngroup = "ntf",
		team = TEAM_MTF,
		model = "models/kutarum/scpfp/playermodels/ntf.mdl",
		usehead = true,
		weps = { "tfa_fp_m4a1" },
		ammo = { ["556x45"] = 120 },
		helmet = "ntf_helmet",
		vest = "ntf_vest",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		inv_slots = 9,
		maxhp = 120,
		hp = 120,
		maxstamina = 140,
		stamina = 140,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 235,
		jumppower = 175,
		tasks = {
			"clear_facility",
			"eliminate_scps",
			"escort_personnel",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
		end,
	},
	["gocsoldier"] = {
		spawngroup = "goc",
		team = TEAM_GOC,
		model = "models/kutarum/scpfp/playermodels/goc.mdl",
		usehead = true,
		weps = { "tfa_fp_mk17" },
		ammo = { ["762x51"] = 80 },
		helmet = "goc_helmet",
		vest = "goc_vest",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		inv_slots = 9,
		maxhp = 120,
		hp = 120,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"assist_foundation",
			"eliminate_scps",
			"escort_personnel",
		},
		callback = function( ply )
			ply:GiveKeycard( "goc" )
		end,
	},
	["grusoldier"] = {
		spawngroup = "gru",
		team = TEAM_GRU,
		model = "models/kutarum/scpfp/playermodels/gru.mdl",
		usehead = true,
		weps = { "tfa_fp_val" },
		ammo = { ["9x39"] = 100 },
		helmet = "gru_helmet",
		vest = "gru_vest",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		maxhp = 125,
		hp = 125,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"escort_gru_agent",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
		end,
	},
	["spearsoldier"] = {
		spawngroup = "spear",
		team = TEAM_SPEAR,
		model = "models/kutarum/scpfp/playermodels/spear.mdl",
		usehead = true,
		weps = { "tfa_fp_acr" },
		ammo = { ["556x45"] = 120 },
		helmet = "spear_helmet",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		maxhp = 125,
		hp = 125,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"eliminate_gru",
			"disrupt_gru_agent_evac",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
		end,
	},
	["cisoldier"] = {
		spawngroup = "ci",
		team = TEAM_CI,
		model = "models/kutarum/scpfp/playermodels/ci.mdl",
		usehead = true,
		weps = { "tfa_fp_badger" },
		ammo = { ["556x45"] = 120 },
		helmet = "ci_helmet",
		vest = "ci_vest",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		inv_slots = 12,
		maxhp = 130,
		hp = 130,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"eliminate_personnel",
			"collect_scps",
			"capture_d",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
		end,
	},
	["cicom"] = {
		spawngroup = "ci",
		team = TEAM_CI,
		model = "models/kutarum/scpfp/playermodels/ci_com.mdl",
		usehead = true,
		max = 1,
		weight = 3,
		weps = { "tfa_fp_badger" },
		ammo = { ["556x45"] = 120 },
		helmet = "ci_helmet",
		vest = "ci_vest",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		inv_slots = 12,
		maxhp = 140,
		hp = 140,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 240,
		jumppower = 175,
		tasks = {
			"eliminate_personnel",
			"collect_scps",
			"capture_d",
			"rule_squad",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
		end,
	},
	["shsoldier"] = {
		spawngroup = "sh",
		team = TEAM_SH,
		model = "models/kutarum/scpfp/playermodels/sh.mdl",
		usehead = true,
		weps = { "tfa_fp_sg552" },
		ammo = { ["556x45"] = 120 },
		vest = "sh_vest",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		inv_slots = 9,
		maxhp = 110,
		hp = 120,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"team_up_with_sentient_scps",
			"collect_scps",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
		end,
	},
	["shcom"] = {
		spawngroup = "sh",
		team = TEAM_SH,
		model = "models/kutarum/scpfp/playermodels/sh_com.mdl",
		usehead = true,
		max = 1,
		weps = { "tfa_fp_sg552" },
		ammo = { ["556x45"] = 120 },
		vest = "sh_vest",
		blockhelmet = true,
		blockvest = true,
		noarmordrop = true,
		inv_slots = 9,
		maxhp = 110,
		hp = 120,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"team_up_with_sentient_scps",
			"collect_scps",
			"rule_squad",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )

			ABILITIES.Setup( ply, "shmobilize" )
		end,
	},
	["cbgsoldier"] = {
		spawngroup = "cbg",
		team = TEAM_CBG,
		model = "models/kutarum/scpfp/playermodels/cbg.mdl",
		usehead = true,
		weps = { "tfa_fp_ump" },
		ammo = { ["45acp"] = 120 },
		helmet = "cbg_mask",
		vest = "cbg_plate_holder",
		maxhp = 100,
		hp = 100,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"kill_everyone",
			"hack_servers",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
		end,
	},
	["cbgpsycho"] = {
		spawngroup = "cbg",
		team = TEAM_CBG,
		model = "models/kutarum/scpfp/playermodels/cbg.mdl",
		usehead = true,
		max = 1,
		weight = 3,
		weps = { "tfa_fp_spas", "fp_vicodin" },
		ammo = { ["12gauge"] = 120 },
		helmet = "cbg_mask",
		vest = "cbg_plate_holder",
		maxhp = 120,
		hp = 120,
		maxstamina = 130,
		stamina = 130,
		walkspeed = 125,
		crouchspeed = 0.5,
		slowwalkspeed = 85,
		runspeed = 230,
		jumppower = 175,
		tasks = {
			"kill_everyone",
			"consume_pills",
			"hack_servers",
		},
		callback = function( ply )
			ply:GiveKeycard( "mtf" )
			ply:ApplyEffect( "calm", 150 )
		end,
	},
}

function GetAllClasses()
	return CLASSES
end

local PLAYER = FindMetaTable( "Player" )

function PLAYER:GetFPClass()
	if !self.Get_FPClass then
		self:DataTables()
	end

	return self:Get_FPClass()
end 

function PLAYER:SetFPClass( class )
	if !self.Set_FPClass then
		self:DataTables()
	end

	self:Set_FPClass( class )
end 