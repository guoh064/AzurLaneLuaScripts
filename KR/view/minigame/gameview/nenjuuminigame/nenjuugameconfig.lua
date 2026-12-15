local slot0_0
slot0_0 = {
	DECOY_RANGE = 5,
	BLACK_HOLE_RANGE = 2,
	LANTERN_RANGE = 3,
	TIME_INTERVAL = 0.016666666666666666,
	STAGE_CONFIG = {
		BASE_CONFIG = {
			base_rate = 1,
			wave = {
				{
					"Item_1",
					5,
					10
				},
				{
					"Item_2",
					5,
					20
				},
				{
					"Item_3",
					5,
					30
				},
				{
					"Item_4",
					5,
					40
				}
			},
			extra_time = {
				120,
				1000
			},
			ability_rate = {
				gravity = 0.5,
				teleport = 0.5,
				doppelgangers = 0.5,
				rush = 0.5,
				delay = 0.5,
				blackhole = 0.5,
				stealth = 0.5,
				breakpassable = 0.5
			},
			ability_config = {
				gravity = true,
				teleport = true,
				doppelgangers = true,
				rush = true,
				delay = true,
				blackhole = true,
				stealth = true,
				breakpassable = true
			}
		},
		Spring23Level_1 = {
			base_rate = 1,
			wave = {
				{
					"Item_1",
					30,
					10
				},
				{
					"Item_2",
					40,
					10
				}
			},
			extra_time = {
				120,
				300
			},
			ability_rate = {
				blackhole = 0.5,
				teleport = 0.5,
				rush = 0.5
			},
			ability_config = {
				blackhole = true,
				teleport = true,
				rush = true
			}
		},
		Spring23Level_2 = {
			base_rate = 1,
			wave = {
				{
					"Item_3",
					20,
					20
				},
				{
					"Item_4",
					30,
					20
				}
			},
			extra_time = {
				120,
				300
			},
			ability_rate = {
				blackhole = 0.5,
				teleport = 0.5,
				breakpassable = 0.5,
				rush = 0.5
			},
			ability_config = {
				blackhole = true,
				teleport = true,
				breakpassable = true,
				rush = true
			}
		},
		Spring23Level_3 = {
			base_rate = 1,
			wave = {
				{
					"Item_6",
					30,
					20
				},
				{
					"Item_5",
					30,
					20
				}
			},
			extra_time = {
				150,
				500
			},
			ability_rate = {
				blackhole = 0.5,
				teleport = 0.5,
				doppelgangers = 0.5,
				rush = 0.5,
				breakpassable = 0.5
			},
			ability_config = {
				blackhole = true,
				teleport = true,
				doppelgangers = true,
				rush = true,
				breakpassable = true
			}
		},
		Spring23Level_4 = {
			base_rate = 1,
			wave = {
				{
					"Item_1",
					30,
					20
				},
				{
					"Item_3",
					30,
					30
				}
			},
			extra_time = {
				150,
				500
			},
			ability_rate = {
				blackhole = 0.5,
				teleport = 0.5,
				doppelgangers = 0.5,
				rush = 0.5,
				delay = 0.5,
				breakpassable = 0.5
			},
			ability_config = {
				blackhole = true,
				teleport = true,
				doppelgangers = true,
				rush = true,
				delay = true,
				breakpassable = true
			}
		},
		Spring23Level_5 = {
			base_rate = 1,
			wave = {
				{
					"Item_2",
					20,
					40
				},
				{
					"Item_4",
					20,
					40
				}
			},
			extra_time = {
				150,
				500
			},
			ability_rate = {
				blackhole = 0.5,
				teleport = 0.5,
				doppelgangers = 0.5,
				rush = 0.5,
				delay = 0.5,
				stealth = 0.5,
				breakpassable = 0.5
			},
			ability_config = {
				blackhole = true,
				teleport = true,
				doppelgangers = true,
				rush = true,
				delay = true,
				stealth = true,
				breakpassable = true
			}
		},
		Spring23Level_6 = {
			base_rate = 1,
			wave = {
				{
					"Item_1",
					30,
					30
				},
				{
					"Item_3",
					30,
					40
				}
			},
			extra_time = {
				150,
				600
			},
			ability_rate = {
				blackhole = 0.5,
				teleport = 0.5,
				doppelgangers = 0.5,
				rush = 0.5,
				delay = 0.5,
				stealth = 0.5,
				gravity = 0.5,
				breakpassable = 0.5
			},
			ability_config = {
				blackhole = true,
				teleport = true,
				doppelgangers = true,
				rush = true,
				delay = true,
				stealth = true,
				gravity = true,
				breakpassable = true
			}
		},
		Spring23Level_7 = {
			base_rate = 1,
			wave = {
				{
					"Item_1",
					5,
					70
				},
				{
					"Item_2",
					5,
					70
				},
				{
					"Item_3",
					5,
					70
				},
				{
					"Item_4",
					5,
					70
				},
				{
					"Item_6",
					5,
					70
				},
				{
					"Item_5",
					5,
					70
				}
			},
			extra_time = {
				120,
				700
			},
			ability_rate = {
				blackhole = 0.5,
				teleport = 0.5,
				doppelgangers = 0.5,
				rush = 0.5,
				delay = 0.5,
				stealth = 0.5,
				gravity = 0.5,
				breakpassable = 0.5
			},
			ability_config = {
				blackhole = true,
				teleport = true,
				doppelgangers = true,
				rush = true,
				delay = true,
				stealth = true,
				gravity = true,
				breakpassable = true
			}
		}
	}
}

slot0_0.GetStageConfig = function(slot0)
	return setmetatable(slot0_0.STAGE_CONFIG[slot0] or {}, {
		__index = slot0_0.STAGE_CONFIG.BASE_CONFIG
	})
end

slot0_0.GetCreateConfig = function(slot0_1)
	local slot1_1
	slot1_1 = {}

	switch(slot0_1.name, {
		FuShun = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetFuShun)
			table.insert(slot1_1, "character/FuShun")
			table.insert(slot1_1, "character")
		end,
		Nenjuu = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetNenjuu)
			table.insert(slot1_1, "character/Nenjuu")
			table.insert(slot1_1, "character")
		end,
		Nenjuu_Doppelgangers = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetNenjuu)
			table.insert(slot1_1, "character/Nenjuu_Doppelgangers")
			table.insert(slot1_1, "character")
		end,
		Ice = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetIce)
			table.insert(slot1_1, "object/Ice")
			table.insert(slot1_1, "object")
		end,
		Bomb = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetBomb)
			table.insert(slot1_1, "effect/Bomb")
			table.insert(slot1_1, "object")
		end,
		SignWarp = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetTimeEffect)
			table.insert(slot1_1, "effect/SignWarp")
			table.insert(slot1_1, "effect")
		end,
		Rock = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Rock")
			table.insert(slot1_1, "object")
		end,
		BlackHole = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetBlackHole)
			table.insert(slot1_1, "object/BlackHole")
			table.insert(slot1_1, "object")
		end,
		Decoy = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetEffect)
			table.insert(slot1_1, "effect/Decoy")
			table.insert(slot1_1, "effect")
		end,
		EF_bk_Flash_Jump = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetEffect)
			table.insert(slot1_1, "effect/EF_bk_Flash_Jump")
			table.insert(slot1_1, "effect")
		end,
		EF_bk_Flash_Land = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_bk_Flash_Land")
			table.insert(slot1_1, "effect")
		end,
		EF_Break_E = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetEffect)
			table.insert(slot1_1, "effect/EF_Break_E")
			table.insert(slot1_1, "effect")
		end,
		EF_Break_N = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetEffect)
			table.insert(slot1_1, "effect/EF_Break_N")
			table.insert(slot1_1, "effect")
		end,
		EF_Break_S = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetEffect)
			table.insert(slot1_1, "effect/EF_Break_S")
			table.insert(slot1_1, "effect")
		end,
		EF_Break_W = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetEffect)
			table.insert(slot1_1, "effect/EF_Break_W")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_E = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_E")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_S = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_S")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_N = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_N")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_W = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_W")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_Hit_W_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_Hit_W_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_Hit_W_fr = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_Hit_W_fr")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_Hit_E_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_Hit_E_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_Hit_E_fr = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_Hit_E_fr")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_Hit_N = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_Hit_N")
			table.insert(slot1_1, "effect")
		end,
		EF_Attack_Hit_S = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_Attack_Hit_S")
			table.insert(slot1_1, "effect")
		end,
		EF_bk_Freeze = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_bk_Freeze")
			table.insert(slot1_1, "effect")
		end,
		EF_bk_overlay_Lantern = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_bk_overlay_Lantern")
			table.insert(slot1_1, "effect")
		end,
		Lamp_A = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Lamp_A")
			table.insert(slot1_1, "object")

			slot0_1.hide = true
		end,
		Pine = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Pine")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
		end,
		Plum = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Plum")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
		end,
		Pond = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Pond")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
		end,
		Manjuu_fishing = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Manjuu_fishing")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
		end,
		Fire = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Fire")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(3, 3)
		end,
		Building_A = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Building_A")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(3, 3)
			slot0_1.hide = true
		end,
		Item_1 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetItem)
			table.insert(slot1_1, "object/Item")
			table.insert(slot1_1, "object")
		end,
		Item_2 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetItem)
			table.insert(slot1_1, "object/Item")
			table.insert(slot1_1, "object")
		end,
		Item_3 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetItem)
			table.insert(slot1_1, "object/Item")
			table.insert(slot1_1, "object")
		end,
		Item_4 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetItem)
			table.insert(slot1_1, "object/Item")
			table.insert(slot1_1, "object")
		end,
		Item_5 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetItem)
			table.insert(slot1_1, "object/Item")
			table.insert(slot1_1, "object")
		end,
		Item_6 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetItem)
			table.insert(slot1_1, "object/Item")
			table.insert(slot1_1, "object")
		end,
		EF_fr_Inactivate = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetSubEffect)
			table.insert(slot1_1, "effect/EF_fr_Inactivate")
			table.insert(slot1_1, "object")
		end,
		EF_Ghost_E_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Ghost_E_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Ghost_N_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Ghost_N_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Ghost_N_fr = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Ghost_N_fr")
			table.insert(slot1_1, "effect")
		end,
		EF_Ghost_S_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Ghost_S_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Ghost_W_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Ghost_W_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Nenjuu_Ghost_E_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Nenjuu_Ghost_E_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Nenjuu_Ghost_N_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Nenjuu_Ghost_N_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Nenjuu_Ghost_N_fr = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Nenjuu_Ghost_N_fr")
			table.insert(slot1_1, "effect")
		end,
		EF_Nenjuu_Ghost_S_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Nenjuu_Ghost_S_bk")
			table.insert(slot1_1, "effect")
		end,
		EF_Nenjuu_Ghost_W_bk = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetRushEffect)
			table.insert(slot1_1, "effect/EF_Nenjuu_Ghost_W_bk")
			table.insert(slot1_1, "effect")
		end,
		Snow_1 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Snow_1")
			table.insert(slot1_1, "object")
		end,
		Snow_2 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Snow_2")
			table.insert(slot1_1, "object")
		end,
		Snow_3 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Snow_3")
			table.insert(slot1_1, "object")
		end,
		Snow_4 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Snow_4")
			table.insert(slot1_1, "object")
		end,
		Snow_5 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Snow_5")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 1)
			slot0_1.hide = true
		end,
		Lamp_B1 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Lamp_B1")
			table.insert(slot1_1, "object")

			slot0_1.hide = true
		end,
		Lamp_B2 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Lamp_B2")
			table.insert(slot1_1, "object")

			slot0_1.hide = true
		end,
		Building_B = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Building_B")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(4, 3)
			slot0_1.hide = true
		end,
		["1_Arbor_1"] = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetArbor)
			table.insert(slot1_1, "object/Arbor")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
			slot0_1.hide = true
		end,
		["1_Arbor_2"] = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetArbor)
			table.insert(slot1_1, "object/Arbor")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
			slot0_1.hide = true
		end,
		["1_Arbor_3"] = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetArbor)
			table.insert(slot1_1, "object/Arbor")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
			slot0_1.hide = true
		end,
		["1_Arbor_4"] = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetArbor)
			table.insert(slot1_1, "object/Arbor")
			table.insert(slot1_1, "object")

			slot0_1.size = NewPos(2, 2)
			slot0_1.hide = true
		end,
		Dango_1 = function ()
			table.insert(slot1_1, NenjuuGameNameSpace.TargetObject)
			table.insert(slot1_1, "object/Dango")
			table.insert(slot1_1, "object")
		end
	}, function ()
		warning("name error:" .. slot0_1.name)
		table.insert(slot1_1, false)
	end)

	return unpack(slot1_1)
end

slot0_0.SKILL_LEVEL_CONFIG = {
	ice = {
		level = 1,
		cost = {
			0,
			1000,
			1000
		},
		param = {
			7,
			9,
			11
		}
	},
	flash = {
		level = 0,
		cost = {
			2000,
			2000,
			2000
		},
		param = {
			30,
			25,
			20
		}
	},
	rush = {
		level = 0,
		cost = {
			2000,
			2000,
			2000
		},
		param = {
			{
				5,
				1.2
			},
			{
				5,
				1.3
			},
			{
				7,
				1.3
			}
		}
	},
	blessing = {
		level = 0,
		cost = {
			2000,
			1000,
			1000
		},
		param = {
			1.03,
			1.06,
			1.1
		}
	},
	decoy = {
		level = 0,
		cost = {
			5000
		}
	},
	bomb = {
		level = 0,
		cost = {
			1000
		}
	},
	lantern = {
		level = 0,
		cost = {
			1000
		}
	}
}

slot0_0.GetSkillParam = function(slot0, slot1)
	return slot0_0.SKILL_LEVEL_CONFIG[slot0].param[slot1]
end

slot0_0.ITEM_LIST = {
	"bomb",
	"lantern"
}

slot0_0.ParsingElements = function(slot0)
	local slot1
	slot1 = {
		high = slot0[1] or 0,
		count = slot0[2] or 0,
		item = slot0[3] and slot0_0.ITEM_LIST[slot0[3]] or nil
	}

	for slot5 = 1, 7 do
		slot1["stage_" .. slot5] = slot0[slot5 + 3] or 0
	end

	slot1.level = {}

	for slot5, slot6 in ipairs({
		"bomb",
		"lantern",
		"ice",
		"flash",
		"rush",
		"blessing",
		"decoy"
	}) do
		slot1.level[slot6] = slot0[slot5 + 10] or slot0_0.SKILL_LEVEL_CONFIG[slot6].level
	end

	return slot1
end

slot0_0.ABILITY_LIST = {
	"teleport",
	"rush",
	"breakpassable",
	"gravity",
	"doppelgangers",
	"delay",
	"blackhole",
	"stealth"
}

return slot0_0
