local slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot41, slot42, slot43, slot44, slot45, slot47, slot48, slot50, slot51, slot0_0, slot1_0, slot2_0, slot5_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot53_0, slot54_0, slot55_0, slot56_0, slot57_0, slot58_0
slot0_0 = class("GridGameView", import("..BaseMiniGameView"))
slot1_0 = "battle-boss-4"
slot2_0 = "event:/ui/ddldaoshu2"
slot3 = "event:/ui/niujiao"
slot4 = "event:/ui/taosheng"
slot5_0 = 70
slot6 = "mini_game_time"
slot7 = "mini_game_score"
slot8 = "mini_game_leave"
slot9 = "mini_game_pause"
slot10 = "mini_game_cur_score"
slot11 = "mini_game_high_score"
slot12_0 = "event grid combo"
slot13_0 = "event grid trigger"
slot14_0 = "event move role"
slot15_0 = "event add score"
slot16_0 = "event role special"
slot17_0 = "event special end"
slot18_0 = "event camera in"
slot19_0 = "event camedra out"
slot20_0 = "event ignore time"
slot21_0 = {
	power_grid = 0,
	grid_index = 0,
	special_time = false,
	special_complete = false
}
slot22_0 = {
	{
		index = 1,
		name = "red",
		max = 800
	},
	{
		index = 2,
		name = "yellow",
		max = 800
	},
	{
		index = 3,
		name = "blue",
		max = 800
	}
}
slot23_0 = 0.2
slot24_0 = 50
slot25_0 = 3
slot26_0 = 150
slot27_0 = 500
slot28_0 = 300
slot29_0 = 50
slot30_0 = 4000
slot31_0 = 1
slot32_0 = 3
slot33_0 = {
	1,
	2
}
slot34_0 = {
	1,
	2,
	3
}
slot35_0 = {
	{
		1,
		3
	},
	{
		2,
		3
	},
	{
		1,
		2
	},
	{
		2,
		1
	},
	{
		1,
		3
	},
	{
		2,
		3
	},
	{
		1,
		2
	}
}
slot36_0 = Vector2(0, 0)
slot37_0 = 0.07
slot38_0 = 0.3
slot39_0 = 0.5
slot40_0 = 5
slot41 = "sound start"
slot42 = "sound trigger"
slot43 = "sound end"
slot44 = {
	c_Skill_1 = "c_Skill_1",
	n_Neutral = "n_Neutral",
	n_Combine = "n_Combine",
	n_Skill_2 = "n_Skill_2",
	n_MoveL = "n_MoveL",
	n_Atk = "n_Atk",
	c_MoveR = "c_MoveR",
	n_MoveR = "n_MoveR",
	c_Neutral = "c_Neutral",
	n_Skill_1 = "n_Skill_1",
	c_MoveL = "c_MoveL",
	c_Dmg = "c_Dmg",
	n_Skill_3 = "n_Skill_3",
	n_DMG = "n_DMG",
	c_Atk = "c_Atk"
}
slot45 = {
	n_Move_R = {
		time = 0,
		anim_name = slot44.n_MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0)
		}
	},
	n_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot44.n_Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Move_L = {
		time = 0,
		anim_name = slot44.n_MoveL,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Skill_1 = {
		sound_trigger = "jiguang",
		time = 0,
		anim_name = slot44.n_Skill_1
	},
	n_Skill_2 = {
		sound_trigger = "guangjian",
		time = 0,
		anim_name = slot44.n_Skill_2,
		over_offset = Vector3(0, 0),
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(300, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Skill_3 = {
		sound_trigger = "baozha1",
		time = 0,
		anim_name = slot44.n_Skill_3
	},
	n_Combine = {
		camera = true,
		sound_start = "bianshen",
		time = 0,
		anim_name = slot44.n_Combine
	},
	n_DMG = {
		time = 0,
		anim_name = slot44.n_DMG,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(-50, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_DMG_S = {
		time = 0,
		anim_name = slot44.n_DMG
	},
	n_DMG_Back_R = {
		time = 0,
		anim_name = slot44.n_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Neutral = {
		time = 0,
		anim_name = slot44.n_Neutral
	},
	c_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot44.c_Atk,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(500, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Skill_1 = {
		camera = true,
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot44.c_Skill_1
	},
	c_Dmg = {
		time = 0,
		anim_name = slot44.c_Dmg,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(-50, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Dmg_S = {
		time = 0,
		anim_name = slot44.c_Dmg
	},
	c_MoveL = {
		time = 0,
		anim_name = slot44.c_MoveL,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	c_MoveR = {
		time = 0,
		anim_name = slot44.c_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0)
		}
	},
	c_DMG_Back_R = {
		time = 0,
		anim_name = slot44.c_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	c_Neutral = {
		time = 0,
		anim_name = slot44.c_Neutral
	}
}
slot47 = {
	c_Skill_1 = "c_Skill_1",
	n_Neutral = "n_Neutral",
	n_Combine = "n_Combine",
	n_Skill_2 = "n_Skill_2",
	n_MoveL = "n_MoveL",
	n_Atk = "n_Atk",
	c_MoveR = "c_MoveR",
	n_MoveR = "n_MoveR",
	c_Neutral = "c_Neutral",
	n_Skill_1 = "n_Skill_1",
	c_MoveL = "c_MoveL",
	c_Dmg = "c_DMG",
	n_Skill_3 = "n_Skill_3",
	n_DMG = "n_DMG",
	c_Atk = "c_ATK"
}
slot48 = {
	n_Move_R = {
		time = 0,
		anim_name = slot47.n_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(500, 0, 0)
		}
	},
	n_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot47.n_Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Move_L = {
		time = 0,
		anim_name = slot47.n_MoveL,
		move = {
			time = 0.4,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Skill_1 = {
		sound_trigger = "baozha1",
		time = 0,
		anim_name = slot47.n_Skill_1,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0)
		}
	},
	n_Skill_2 = {
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot47.n_Skill_2
	},
	n_Skill_3 = {
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot47.n_Skill_3,
		over_offset = Vector3(247, 2),
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(350, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Combine = {
		camera = true,
		sound_start = "bianshen",
		time = 0,
		anim_name = slot47.n_Combine
	},
	n_DMG = {
		time = 0,
		anim_name = slot47.n_DMG,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(-50, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_DMG_S = {
		time = 0,
		anim_name = slot47.n_DMG
	},
	n_DMG_Back_R = {
		time = 0,
		anim_name = slot47.n_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Neutral = {
		time = 0,
		anim_name = slot47.n_Neutral
	},
	c_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot47.c_Atk,
		move = {
			time = 0.4,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Skill_1 = {
		camera = true,
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot47.c_Skill_1
	},
	c_Dmg = {
		time = 0,
		anim_name = slot47.c_Dmg,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(-50, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Dmg_S = {
		time = 0,
		anim_name = slot47.c_Dmg
	},
	c_MoveL = {
		time = 0,
		anim_name = slot47.c_MoveL,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_MoveR = {
		time = 0,
		anim_name = slot47.c_MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_DMG_Back_R = {
		time = 0,
		anim_name = slot47.c_MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Neutral = {
		time = 0,
		anim_name = slot47.c_Neutral
	}
}
slot50 = {
	Neutral = "Neutral",
	MoveL = "MoveL",
	Skill_2 = "skill_2",
	Atk = "ATK",
	Skill_1 = "skill_1",
	DMG = "DMG",
	MoveR = "MoveR"
}
slot51 = {
	Move_R = {
		time = 0,
		anim_name = slot50.MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(500, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot50.Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	Move_L = {
		time = 0,
		anim_name = slot50.MoveL,
		move = {
			time = 0.4,
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	Skill_1 = {
		sound_trigger = "jiguang",
		time = 0,
		anim_name = slot50.Skill_1
	},
	Skill_2 = {
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot50.Skill_2,
		over_offset = Vector2(115, 0)
	},
	DMG = {
		time = 0,
		anim_name = slot50.DMG,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(-50, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	DMG_Back_R = {
		time = 0,
		anim_name = slot50.MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	DMG_S = {
		time = 0,
		anim_name = slot50.DMG
	},
	Neutral = {
		time = 0,
		anim_name = slot50.Neutral
	}
}
slot53_0 = {
	{
		index = 1,
		name = "role1",
		skill = {
			{
				name = "normalAtk",
				power_index = 0,
				special_time = false,
				atk_index = 1,
				score = {
					100,
					100
				},
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.n_Atk,
					slot45.n_Move_L
				}
			},
			{
				name = "skill1",
				power_index = 1,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					1
				},
				actions = {
					slot45.n_Skill_1
				}
			},
			{
				name = "skill2",
				power_index = 2,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					2
				},
				actions = {
					slot45.n_Skill_2,
					slot45.n_Move_L
				}
			},
			{
				name = "skill3",
				power_index = 3,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					3
				},
				actions = {
					slot45.n_Skill_3
				}
			},
			{
				dmg_index = 2,
				name = "DMG",
				power_index = 0,
				special_time = false,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.n_DMG,
					slot45.n_DMG_Back_R
				}
			},
			{
				dmg_index = 1,
				name = "DMGS",
				power_index = 0,
				special_time = false,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.n_DMG_S
				}
			},
			{
				special_end = true,
				name = "special_end",
				power_index = 0,
				special_time = false,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.n_DMG_Back_R
				}
			},
			{
				special_trigger = true,
				name = "Combine",
				power_index = 0,
				anim_bool = "special",
				special_time = true,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.n_Combine
				}
			},
			{
				name = "AtkS",
				power_index = 0,
				special_time = true,
				atk_index = 1,
				score = {
					300,
					300
				},
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.c_Atk,
					slot45.c_MoveL
				}
			},
			{
				name = "Skill1S",
				power_index = 1,
				special_time = true,
				atk_index = 2,
				score = {
					1000,
					1000
				},
				grid_index = {
					1
				},
				actions = {
					slot45.c_Skill_1
				}
			},
			{
				name = "Skill1S",
				power_index = 2,
				special_time = true,
				atk_index = 2,
				score = {
					1000,
					1000
				},
				grid_index = {
					2
				},
				actions = {
					slot45.c_Skill_1
				}
			},
			{
				name = "Skill1S",
				power_index = 3,
				special_time = true,
				atk_index = 2,
				score = {
					1000,
					1000
				},
				grid_index = {
					3
				},
				actions = {
					slot45.c_Skill_1
				}
			},
			{
				dmg_index = 2,
				name = "cDmg",
				power_index = 0,
				special_time = true,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.c_Dmg,
					slot45.c_DMG_Back_R
				}
			},
			{
				dmg_index = 1,
				name = "cDmgS",
				power_index = 0,
				special_time = true,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot45.c_Dmg_S
				}
			}
		},
		actions = slot45
	},
	{
		index = 2,
		name = "role2",
		skill = {
			{
				name = "normalAtk",
				power_index = 0,
				special_time = false,
				atk_index = 1,
				score = {
					100,
					100
				},
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.n_Atk,
					slot48.n_Move_L
				}
			},
			{
				name = "skill1",
				power_index = 1,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					1
				},
				actions = {
					slot48.n_Move_R,
					slot48.n_Skill_1,
					slot48.n_Move_L
				}
			},
			{
				name = "skill2",
				power_index = 2,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					2
				},
				actions = {
					slot48.n_Skill_2
				}
			},
			{
				name = "skill3",
				power_index = 3,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					3
				},
				actions = {
					slot48.n_Skill_3,
					slot48.n_Move_L
				}
			},
			{
				dmg_index = 2,
				name = "n_DMG",
				power_index = 0,
				special_time = false,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.n_DMG,
					slot48.n_DMG_Back_R
				}
			},
			{
				dmg_index = 1,
				name = "n_DMGS",
				power_index = 0,
				special_time = false,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.n_DMG_S
				}
			},
			{
				special_end = true,
				name = "special_end",
				power_index = 0,
				special_time = false,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.n_DMG_Back_R
				}
			},
			{
				special_trigger = true,
				name = "Combine",
				power_index = 0,
				anim_bool = "special",
				special_time = true,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.n_Combine
				}
			},
			{
				name = "AtkS",
				power_index = 0,
				special_time = true,
				atk_index = 1,
				score = {
					200,
					200
				},
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.c_Atk,
					slot48.c_MoveL
				}
			},
			{
				name = "Skill1S",
				power_index = 1,
				special_time = true,
				atk_index = 2,
				score = {
					1000,
					1000
				},
				grid_index = {
					1
				},
				actions = {
					slot48.c_Skill_1
				}
			},
			{
				name = "Skill1S",
				power_index = 2,
				special_time = true,
				atk_index = 2,
				score = {
					1000,
					1000
				},
				grid_index = {
					2
				},
				actions = {
					slot48.c_Skill_1
				}
			},
			{
				name = "Skill1S",
				power_index = 3,
				special_time = true,
				atk_index = 2,
				score = {
					1000,
					1000
				},
				grid_index = {
					3
				},
				actions = {
					slot48.c_Skill_1
				}
			},
			{
				dmg_index = 2,
				name = "c_Dmg",
				power_index = 0,
				special_time = true,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.c_Dmg,
					slot48.c_DMG_Back_R
				}
			},
			{
				dmg_index = 1,
				name = "c_DmgS",
				power_index = 0,
				special_time = true,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot48.c_Dmg_S
				}
			}
		},
		actions = slot48
	},
	{
		index = 3,
		name = "enemy1",
		skill = {
			{
				name = "normalAtk",
				power_index = 0,
				special_time = false,
				atk_index = 1,
				score = {
					100,
					100
				},
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot51.Atk,
					slot51.Move_L
				}
			},
			{
				name = "skill1",
				power_index = 1,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					1
				},
				actions = {
					slot51.Skill_1
				}
			},
			{
				name = "skill2",
				power_index = 2,
				special_time = false,
				atk_index = 2,
				score = {
					500,
					500
				},
				grid_index = {
					2,
					3
				},
				actions = {
					slot51.Move_R,
					slot51.Skill_2,
					slot51.Move_L
				}
			},
			{
				dmg_index = 2,
				name = "DMG",
				special_time = false,
				actions = {
					slot51.DMG,
					slot51.DMG_Back_R
				}
			},
			{
				dmg_index = 1,
				name = "DMG_Stand",
				special_time = false,
				actions = {
					slot51.DMG_S
				}
			}
		},
		actions = slot51
	}
}

slot54_0 = function(slot0_1, slot1_1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = {}
	slot3_1 = 12
	slot4_1 = 0.3
	slot5_1 = Vector2(138, 150)
	slot6_1 = 2500
	slot7_1 = 0
	slot8_1 = 100
	slot9_1 = {
		{
			index = 1,
			name = "red"
		},
		{
			index = 2,
			name = "yellow"
		},
		{
			index = 3,
			name = "blue"
		}
	}

	slot2.ctor = function(slot0)
		local slot5
		slot0._boxTf = slot0_1
		slot0._event = slot1_1
		slot0._gridEffect = findTF(slot0._boxTf, "effectGrid")
		slot0._content = findTF(slot0._boxTf, "viewport/content")
		slot0.tplGrid = findTF(slot0_1, "tplGrid")

		setActive(slot0.tplGrid, false)

		slot0.grids = {}
		slot0.effects = {}
		slot0.combo = 0

		for slot4 = 1, slot3_1 do
			slot5 = tf(instantiate(slot0._gridEffect))

			setParent(slot5, slot0._content)
			setActive(slot5, false)

			slot5.anchoredPosition = Vector2(slot5_1.x * slot4 - slot5_1.x / 2, slot5_1.y / 2)

			table.insert(slot0.effects, slot5)
		end
	end

	slot2.start = function(slot0)
		slot0.nextCheck = false

		slot0:initGrids(false)

		for slot4 = 1, #slot0.effects do
			setActive(slot0.effects[slot4], false)
		end
	end

	slot2.step = function(slot0_2)
		local slot1, slot2, slot3, slot6, slot8, slot9
		if slot0_2.takeAwayTime and slot0_2.takeAwayTime > 0 then
			slot0_2.takeAwayTime = slot0_2.takeAwayTime - Time.deltaTime

			return
		end

		slot0_2.gridCreateIndex = 1
		slot1 = false

		for slot5 = 1, #slot0_2.grids do
			local slot7_2
			slot6 = slot0_2.grids[slot5]
			slot7_2 = slot5

			if not slot6.checkAble then
				slot1 = slot1 or true
				slot8 = (slot5 - 1) * slot5_1.x

				if slot8 < slot6.tf.anchoredPosition.x then
					slot6.tf.anchoredPosition = Vector2(slot6.tf.anchoredPosition.x - slot6.speed * Time.deltaTime, 0)

					if slot6.speed < slot6_1 then
						slot6.speed = slot6.speed + slot8_1
					end
				end

				if slot6.tf.anchoredPosition.x <= slot8 then
					slot6.speed = 0
					slot6.checkAble = true

					if slot6.tf.anchoredPosition.x < slot8 then
						slot6.tf.anchoredPosition = Vector2(slot8, 0)
					end
				end
			end

			if not slot6.eventAble then
				GetComponent(slot6.tf, typeof(EventTriggerListener)):AddPointDownFunc(function ()
					local slot0, slot1
					if slot0_2.nextCheck == false then
						slot0, slot1 = slot0_2:triggerDownGrid(slot7_2)

						if #slot0 >= 2 then
							slot0_2.nextCheck = true

							slot0_2:takeAwayGrid(slot0)
							slot0_2:insertGrids()
							slot0_2._event:emit(slot12_0, {
								series = #slot0,
								combo = slot0_2.combo,
								index = slot1
							})

							slot0_2.combo = slot0_2.combo + 1
						else
							slot0_2.nextCheck = true

							slot0_2:takeAwayGrid({
								slot7_2
							})
							slot0_2:insertGrids()
						end
					end
				end)

				slot6.eventAble = true
			end
		end

		if not slot1 and slot0_2.nextCheck then
			slot2 = slot0_2:getSeriesGrids()

			if #slot2 > 0 then
				slot3 = {}

				for slot7 = 1, #slot2 do
					slot8 = slot2[slot7].series
					slot9 = slot2[slot7].gridIndex

					for slot13 = 1, #slot8 do
						table.insert(slot3, slot8[slot13])
					end

					slot0_2._event:emit(slot12_0, {
						series = #slot8,
						combo = slot0_2.combo,
						index = slot9
					})
				end

				slot0_2:clearGridSeriesAble()
				slot0_2:takeAwayGrid(slot3)
				slot0_2:insertGrids()

				slot0_2.nextCheck = true
				slot0_2.combo = slot0_2.combo + 1
			else
				slot0_2.nextCheck = false

				if not slot21_0.special_time then
					slot0_2.combo = 0
				end
			end
		end
	end

	slot2.clear = function(slot0)
		for slot4 = 1, #slot0.grids do
			if slot0.grids[slot4].tf then
				destroy(slot0.grids[slot4].tf)
			end
		end

		slot0.grids = {}
		slot0.gridCreateIndex = 1
	end

	slot2.clearGridSeriesAble = function(slot0)
		for slot4 = 1, #slot0.grids do
			if slot0.grids[slot4].seriesAble then
				slot0.grids[slot4].seriesAble = false
			end
		end
	end

	slot2.getSeriesGrids = function(slot0)
		local slot1, slot2, slot3, slot8
		slot1 = {}
		slot2 = nil
		slot3 = {}

		for slot7 = 1, #slot0.grids do
			slot8 = slot0.grids[slot7]

			if not slot2 then
				slot2 = slot8.index

				table.insert(slot3, slot7)
			elseif slot2 == slot8.index then
				table.insert(slot3, slot7)

				if #slot3 >= 3 and slot7 == #slot0.grids and slot0:checkSeriesAble(slot3) then
					table.insert(slot1, {
						series = slot3,
						gridIndex = slot2
					})
				end
			elseif slot2 ~= slot8.index then
				if #slot3 >= 3 and slot0:checkSeriesAble(slot3) then
					table.insert(slot1, {
						series = slot3,
						gridIndex = slot2
					})
				end

				slot2 = slot8.index

				table.insert({}, slot7)
			end
		end

		return slot1
	end

	slot2.checkSeriesAble = function(slot0, slot1)
		for slot5 = 1, #slot1 do
			if slot0.grids[slot1[slot5]].seriesAble then
				return true
			end
		end

		return false
	end

	slot2.insertGrids = function(slot0)
		local slot1
		slot1 = slot3_1 - #slot0.grids

		for slot5 = 1, slot1 do
			table.insert(slot0.grids, slot0:createGridData())
		end

		if slot0:checkGridsSeries() then
			slot0:instiateGrids(true)
		else
			slot0:initGrids(true)
		end

		slot0:changeAbleGrids()
	end

	slot2.changeAbleGrids = function(slot0)
		for slot4 = 1, #slot0.grids do
			slot0.grids[slot4].checkAble = false
			slot0.grids[slot4].eventAble = false
			slot0.grids[slot4].speed = slot7_1
		end
	end

	slot2.takeAwayGrid = function(slot0, slot1)
		local slot2, slot6
		table.sort(slot1, function (slot0, slot1)
			return slot0 <= slot1
		end)

		slot0.takeAwayTime = slot4_1
		slot2 = {}

		if slot1[1] - 1 > 0 then
			slot0.grids[slot1[1] - 1].seriesAble = true
		end

		slot6 = "xiaochu"

		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot6)

		for slot6 = #slot1, 1, -1 do
			table.insert(slot2, table.remove(slot0.grids, slot1[slot6]))
			setActive(slot0.effects[slot1[slot6]], false)
			setActive(slot0.effects[slot1[slot6]], true)
		end

		for slot6 = 1, #slot2 do
			destroy(slot2[slot6].tf)

			slot2[slot6] = 0
		end

		slot2 = {}
	end

	slot2.triggerDownGrid = function(slot0, slot1)
		local slot2, slot3
		slot2 = slot0.grids[slot1]
		slot3 = {
			slot1
		}

		if not slot2 then
			return slot3, 0
		end

		for slot7 = slot1 - 1, 1, -1 do
			if slot2.index == slot0.grids[slot7].index then
				table.insert(slot3, slot7)
			else
				break
			end
		end

		for slot7 = slot1 + 1, #slot0.grids do
			if slot2.index == slot0.grids[slot7].index then
				table.insert(slot3, slot7)
			else
				break
			end
		end

		table.sort(slot3, function (slot0, slot1)
			return slot0 <= slot1
		end)

		return slot3, slot2.index
	end

	slot2.initGrids = function(slot0, slot1)
		slot0:clear()

		for slot5 = 1, slot3_1 do
			table.insert(slot0.grids, slot0:createGridData())
		end

		if slot0:checkGridsSeries() then
			slot0:instiateGrids(slot1)
		else
			slot0:initGrids(slot1)
		end

		slot0.nextCheck = false
	end

	slot2.instiateGrids = function(slot0, slot1)
		local slot6, slot7, slot8
		for slot5 = 1, #slot0.grids do
			slot6 = slot0.grids[slot5]

			if not slot6.tf then
				slot7 = tf(instantiate(slot0.tplGrid))

				SetParent(slot7, slot0._content)
				setActive(slot7, true)
				setActive(findTF(slot7, slot6.name), true)

				slot8 = nil
				slot7.anchoredPosition = Vector2(slot1 and (slot3_1 + slot0.gridCreateIndex - 1) * slot5_1.x or (slot0.gridCreateIndex - 1) * slot5_1.x, 0)
				slot0.gridCreateIndex = slot0.gridCreateIndex + 1
				slot6.tf = slot7
			end
		end
	end

	slot2.createGridData = function(slot0, slot1)
		local slot2
		slot2 = nil
		slot2 = (not slot1 or Clone(slot9_1[slot1])) and Clone(slot9_1[math.random(1, #slot9_1)])

		return {
			checkAble = false,
			eventAble = false,
			speed = slot7_1,
			index = slot2.index,
			name = slot2.name
		}
	end

	slot2.checkGridsSeries = function(slot0)
		return true
	end

	slot2:ctor()

	return slot2
end

slot55_0 = false

slot56_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		ctor = function (slot0_2)
			local slot4
			slot0_2._specialTf = slot0_1
			slot0_2._successTf = slot1_1
			slot0_2._effectSuccess = findTF(slot0_2._successTf, "effectSuccess")
			slot0_2._event = slot2_1

			slot4 = function(slot0, slot1, slot2)
				slot0_2:addPowerAmount(slot1.index, slot0_2:getPowerAmount(slot1.series, slot1.combo))
			end

			slot0_2._event:bind(slot12_0, slot4)

			slot0_2.powers = {}

			for slot4 = 1, #slot22_0 do
				table.insert(slot0_2.powers, {
					active = false,
					tf = findTF(slot0_2._specialTf, slot22_0[slot4].name),
					index = slot22_0[slot4].index,
					max = slot22_0[slot4].max,
					cur = slot22_0[slot4].cur
				})
			end

			slot0_2.success = {
				cur = 0,
				slider = GetComponent(findTF(slot0_2._successTf, "box"), typeof(Slider)),
				max = slot30_0
			}
		end,
		start = function (slot0)
			for slot4 = 1, #slot0.powers do
				slot5 = slot0.powers[slot4]
				slot5.cur = 0
				slot5.active = false
			end

			slot0.success.cur = 0
			slot0.success.active = false

			setActive(slot0._effectSuccess, false)
			slot0:resetSpecialData()
			slot0:step()
		end,
		step = function (slot0)
			local slot1, slot2, slot5, slot6, slot7
			for slot4 = 1, #slot0.powers do
				slot5 = slot0.powers[slot4]

				if slot5.active and slot5.cur > 0 then
					slot5.cur = slot5.cur - slot27_0 * Time.deltaTime

					if slot5.cur <= 0 then
						slot5.active = false
						slot5.cur = 0
					end
				end

				slot6 = GetComponent(slot5.tf, typeof(Slider))
				slot7 = slot5.cur > 0 and slot5.cur / slot5.max
				slot6.value = slot7 or 0
			end

			if slot0.success.active and slot0.success.cur > 0 and slot21_0.special_complete then
				slot0.success.cur = slot0.success.cur - slot28_0 * Time.deltaTime

				if slot0.success.cur <= 0 then
					slot0.success.active = false
					slot0.success.cur = 0

					slot0._event:emit(slot17_0)
				end
			end

			if slot0.success.max <= slot0.success.cur or slot0.success.active then
				setActive(slot0._effectSuccess, true)
			else
				setActive(slot0._effectSuccess, false)
			end

			slot1 = slot0.success.slider
			slot2 = slot0.success.cur > 0 and slot0.success.cur / slot0.success.max
			slot1.value = slot2 or 0
			slot21_0.special_time = slot0.success.active
			slot21_0.grid_index = 0
		end,
		clear = function (slot0)
		end,
		updateSpecialData = function (slot0, slot1)
			slot21_0.special_time = slot0.success.active
			slot21_0.grid_index = slot1
			slot21_0.power_grid = 0

			for slot5 = 1, #slot0.powers do
				if slot0.powers[slot5].index == slot1 and slot0.powers[slot5].cur == slot0.powers[slot5].max then
					slot21_0.power_grid = slot0.powers[slot5].index
				end
			end

			slot0._event:emit(slot13_0)
		end,
		resetSpecialData = function (slot0)
			slot21_0.special_complete = false
		end,
		addPowerAmount = function (slot0, slot1, slot2)
			local slot3
			slot3 = slot0:getPowerByIndex(slot1)

			if slot0.success and not slot0.success.active then
				slot0.success.cur = slot0.success.cur + slot2

				if slot0.success.max <= slot0.success.cur then
					slot0.success.cur = slot0.success.max

					if not isActive(slot0._effectSuccess) then
						setActive(slot0._effectSuccess, true)
					end

					slot0.success.active = true
					slot21_0.special_complete = false

					slot0._event:emit(slot16_0)
				end
			end

			if slot3 and not slot3.active then
				slot3.cur = slot3.cur + slot2

				if slot3.max <= slot3.cur then
					slot3.cur = slot3.max
					slot3.active = true
				end
			end

			if slot2 > 0 then
				slot0:updateSpecialData(slot1)
			end
		end,
		getPowerByIndex = function (slot0, slot1)
			for slot5 = 1, #slot0.powers do
				if slot0.powers[slot5].index == slot1 then
					return slot0.powers[slot5]
				end
			end

			return nil
		end,
		getPowerAmount = function (slot0, slot1, slot2)
			if slot1 <= 2 then
				return slot29_0
			end

			return (slot26_0 + (slot1 - slot25_0) * slot24_0) * (1 + slot2 * slot23_0)
		end
	}

	slot3:ctor()

	return slot3
end

slot57_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = {}
	slot4_1 = {
		{
			rate = 0.05,
			source = "scene_background/bg01"
		},
		{
			rate = 0.1,
			source = "scene_background/bg02"
		},
		{
			rate = 0.2,
			source = "scene_background/bg03"
		},
		{
			rate = 0.8,
			source = "scene_background/bg04"
		},
		{
			rate = 1.2,
			source = "scene_front/bg05"
		},
		{
			rate = 1,
			source = "scene/rolePos"
		}
	}

	slot3.ctor = function(slot0_2)
		local slot5
		slot0_2._sceneTf = slot0_1
		slot0_2._event = slot2_1
		slot0_2.bgs = {}
		slot0_2._gameTf = slot1_1
		slot0_2._box = findTF(slot0_2._gameTf, "box")
		slot0_2._specialPower = findTF(slot0_2._gameTf, "specialPower")
		slot0_2._successPower = findTF(slot0_2._gameTf, "successPower")
		slot0_2._top = findTF(slot0_2._gameTf, "top")

		for slot4 = 1, #slot4_1 do
			slot5 = slot4_1[slot4]

			table.insert(slot0_2.bgs, {
				tf = findTF(slot0_2._sceneTf, slot4_1[slot4].source),
				rate = slot4_1[slot4].rate
			})
		end

		slot0_2._bgBackCanvas = GetComponent(findTF(slot0_2._sceneTf, "scene_background"), typeof(CanvasGroup))
		slot0_2._bgFrontCanvas = GetComponent(findTF(slot0_2._sceneTf, "scene_front"), typeof(CanvasGroup))
		slot0_2._bgBeamCanvas = GetComponent(findTF(slot0_2._sceneTf, "scene/bgBeam"), typeof(CanvasGroup))

		slot0_2._event:bind(slot14_0, function (slot0, slot1, slot2)
			local slot3, slot4, slot5
			slot3 = slot1[1]
			slot4 = slot1[2] and -1 or 1
			slot5 = slot1[3]

			if not slot0_2.inCamera then
				slot0_2:setTargetFllow(Vector2(slot4 * slot3.x / 10, slot4 * slot3.y / 10), slot5)
			end
		end)
		slot0_2._event:bind(slot18_0, function (slot0, slot1, slot2)
			slot0_2.inCamera = true

			slot0_2:setTargetFllow(Vector2(550, 100))
			slot0_2:setBeam(false)
		end)
		slot0_2._event:bind(slot19_0, function (slot0, slot1, slot2)
			slot0_2:setTargetFllow(Vector2(0, 0), function ()
			end, true)
			slot0_2:setBeam(true)

			slot0_2.inCamera = false
		end)
	end

	slot3.start = function(slot0)
		local slot6
		slot0.targetVec = Vector2(slot36_0.x, slot36_0.y)
		slot0.currentVec = Vector2(slot36_0.x, slot36_0.y)

		for slot4 = 1, #slot0.bgs do
			slot6 = slot0.bgs[slot4].rate
			slot0.bgs[slot4].tf.anchoredPosition = Vector2(slot0.currentVec.x * slot6, slot0.currentVec.y * slot6)
		end

		slot0._bgBackCanvas.alpha = 1
		slot0._bgFrontCanvas.alpha = 1
		slot0._bgBeamCanvas.alpha = 0

		setActive(slot0._box, true)
		setActive(slot0._specialPower, true)
		setActive(slot0._successPower, true)
		setActive(slot0._top, true)
	end

	slot3.clear = function(slot0)
		if LeanTween.isTweening(go(slot0._sceneTf)) then
			LeanTween.cancel(go(slot0._sceneTf), false)
		end
	end

	slot3.step = function(slot0)
		local slot1, slot2
		slot1 = 0
		slot2 = 0

		if slot0.targetVec.x ~= slot0.currentVec.x then
			slot1 = (slot0.targetVec.x - slot0.currentVec.x) * slot37_0

			if math.abs(slot1) < slot38_0 then
				slot1 = slot38_0 * math.sign(slot1)
			end

			slot0.currentVec.x = slot0.currentVec.x + slot1

			if math.abs(slot0.currentVec.x - slot0.targetVec.x) <= slot38_0 then
				slot0.currentVec.x = slot0.targetVec.x
			end
		end

		if slot0.targetVec.y ~= slot0.currentVec.y then
			slot2 = (slot0.targetVec.y - slot0.currentVec.y) * slot37_0

			if math.abs(slot2) < slot38_0 then
				slot2 = slot38_0 * math.sign(slot2)
			end

			slot0.currentVec.y = slot0.currentVec.y + slot2

			if math.abs(slot0.currentVec.y - slot0.targetVec.y) <= slot38_0 then
				slot0.currentVec.y = slot0.targetVec.y
			end
		end

		if slot1 ~= 0 or slot2 ~= 0 then
			slot0:moveTo(slot0.currentVec)
		end
	end

	slot3.moveTo = function(slot0, slot1)
		for slot5 = 1, #slot0.bgs do
			slot7 = slot0.bgs[slot5].rate
			slot0.bgs[slot5].tf.anchoredPosition = Vector2(slot1.x * slot7, slot1.y * slot7)
		end
	end

	slot3.setTargetFllow = function(slot0, slot1, slot2, slot3)
		if not slot3 then
			slot0.targetVec = slot1
			slot0.moveCallback = slot2
		else
			slot0.currentVec = slot1
			slot0.targetVec = slot1

			slot0:moveTo(slot1)

			if slot2 then
				slot2()
			end
		end
	end

	slot3.setBeam = function(slot0_2, slot1_2, slot2_2)
		if LeanTween.isTweening(go(slot0_2._sceneTf)) then
			LeanTween.cancel(go(slot0_2._sceneTf), false)
		end

		if slot1_2 then
			setActive(slot0_2._box, true)
			setActive(slot0_2._specialPower, true)
			setActive(slot0_2._successPower, true)
			setActive(slot0_2._top, true)
		else
			setActive(slot0_2._box, false)
			setActive(slot0_2._specialPower, false)
			setActive(slot0_2._successPower, false)
			setActive(slot0_2._top, false)
		end

		LeanTween.value(go(slot0_2._sceneTf), 0, 1, 0.2):setOnUpdate(System.Action_float(function (slot0)
			if slot1_2 then
				slot0_2._bgBackCanvas.alpha = slot0
				slot0_2._bgFrontCanvas.alpha = slot0
				slot0_2._bgBeamCanvas.alpha = 1 - slot0
			else
				slot0_2._bgBackCanvas.alpha = 1 - slot0
				slot0_2._bgFrontCanvas.alpha = 1 - slot0
				slot0_2._bgBeamCanvas.alpha = slot0
			end
		end)):setOnComplete(System.Action(function ()
			if slot2_2 then
				slot2_2()
			end
		end))
	end

	slot3:ctor()

	return slot3
end

slot58_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			slot0_2._scene = slot0_1
			slot0_2._tpl = findTF(slot0_2._scene, "tpl")
			slot0_2._leftRolePos = findTF(slot0_2._scene, "rolePos/leftRole")
			slot0_2._rightRolePos = findTF(slot0_2._scene, "rolePos/rightRole")
			slot0_2._event = slot1_1

			slot0_2._event:bind(slot13_0, function ()
				slot0_2:onGridTrigger()
			end)
			slot0_2._event:bind(slot16_0, function ()
				slot0_2:onRoleSpecial()
			end)
			slot0_2._event:bind(slot17_0, function ()
				slot0_2:onRoleSpecialEnd()
			end)
		end,
		start = function (slot0)
			if slot0.leftRole then
				destroy(slot0.leftRole.tf)

				slot0.leftRole = nil
			end

			if slot0.rightRole then
				destroy(slot0.rightRole.tf)

				slot0.rightRole = nil
			end

			slot0.leftRole = slot0:createRole(slot31_0, true, slot0._leftRolePos)
			slot0.rightRole = slot0:createRole(slot32_0, false, slot0._rightRolePos)
			slot0.leftRole.targetRole = slot0.rightRole
			slot0.rightRole.targetRole = slot0.leftRole

			slot0.leftRole.animator:SetTrigger("idle")
			slot0.leftRole.animator:SetBool("special", false)
			slot0.rightRole.animator:SetTrigger("idle")
			slot0.rightRole.animator:SetBool("special", false)

			slot0.leftRole.specialBody = false
			slot0.rightRole.specialBody = false
			slot0.leftRole.anchoredPosition = Vector2(0, 0)
			slot0.rightRole.anchoredPosition = Vector2(0, 0)
			slot0.leftRole.specialTime = false
			slot0.rightRole.specialTime = false
			slot0.playingDatas = {
				[slot0.leftRole.name] = {
					role = slot0.leftRole
				}
			}
			slot0.playingDatas[slot0.leftRole.name].skillDatas = {}
			slot0.playingDatas[slot0.rightRole.name] = {
				role = slot0.rightRole,
				skillDatas = {}
			}
			slot0.skillDeltaTime = 0
			slot0.emptySkillTime = math.random(1, 2)
			slot0.addScore = {
				0,
				0
			}

			slot0._event:emit(slot14_0, {
				Vector2(0, 0),
				false
			})
		end,
		step = function (slot0)
			slot0:checkSkillDeltaTime()
			slot0:checkEmptySkillTime()
		end,
		checkSkillDeltaTime = function (slot0)
			local slot1
			if slot0.skillDeltaTime and slot0.skillDeltaTime <= 0 then
				slot0.skillDeltaTime = slot39_0
			end

			slot0.skillDeltaTime = slot0.skillDeltaTime - Time.deltaTime

			if slot0.skillDeltaTime <= 0 then
				slot1 = false

				for slot5, slot6 in pairs(slot0.playingDatas) do
					if slot6.inPlaying then
						slot1 = true
					end
				end

				if not slot1 then
					for slot5, slot6 in pairs(slot0.playingDatas) do
						if #slot6.skillDatas > 0 then
							if slot6.role == slot0.leftRole then
								print("开始执行角色攻击")
							end

							slot0:applySkillData(slot6)

							break
						end
					end
				end
			end

			slot55_0 = false

			for slot4, slot5 in pairs(slot0.playingDatas) do
				if slot5.inPlaying then
					slot55_0 = true
				end
			end
		end,
		checkEmptySkillTime = function (slot0)
			local slot1, slot2
			if slot0.emptySkillTime and slot0.emptySkillTime <= 0 then
				slot0.emptySkillTime = slot40_0
			end

			slot0.emptySkillTime = slot0.emptySkillTime - Time.deltaTime

			if slot0.emptySkillTime <= 0 then
				slot1 = false

				for slot5, slot6 in pairs(slot0.playingDatas) do
					if slot6.inPlaying then
						slot1 = true
					end
				end

				if not slot1 then
					slot2 = slot0:getRoleEmptySkill(slot0.rightRole)

					if slot2 then
						slot0:addRolePlaying(slot0.rightRole, slot2)
					end
				end
			end
		end,
		getRoleEmptySkill = function (slot0, slot1)
			local slot2, slot7
			slot2 = {}

			for slot6 = 1, #slot1.skill do
				slot7 = slot1.skill[slot6]

				if tobool(slot7.special_time) == slot1.specialBody and slot7.atk_index then
					table.insert(slot2, slot7)
				end
			end

			if #slot2 > 0 then
				return Clone(slot2[math.random(1, #slot2)])
			end

			return nil
		end,
		onRoleSpecial = function (slot0)
			local slot5
			slot0.leftRole.specialTime = true

			for slot4 = 1, #slot0.leftRole.skill do
				slot5 = slot0.leftRole.skill[slot4]

				if slot5.special_trigger then
					slot0:addRolePlaying(slot0.leftRole, Clone(slot5))
				end
			end
		end,
		onRoleSpecialEnd = function (slot0)
			local slot5
			slot0.leftRole.specialTime = false

			for slot4 = 1, #slot0.leftRole.skill do
				slot5 = slot0.leftRole.skill[slot4]

				if not slot5.special_trigger and slot5.special_end then
					slot0:addRolePlaying(slot0.leftRole, Clone(slot5))
				end
			end
		end,
		clear = function (slot0)
			if LeanTween.isTweening(go(slot0._leftRolePos)) then
				LeanTween.cancel(go(slot0._leftRolePos))
			end

			if LeanTween.isTweening(go(slot0._rightRolePos)) then
				LeanTween.cancel(go(slot0._rightRolePos))
			end

			if LeanTween.isTweening(go(slot0.rightRole.tf)) then
				LeanTween.cancel(go(slot0.rightRole.tf))
			end

			if LeanTween.isTweening(go(slot0.leftRole.tf)) then
				LeanTween.cancel(go(slot0.leftRole.tf))
			end
		end,
		onGridTrigger = function (slot0)
			local slot1, slot2, slot3, slot8
			slot1 = slot21_0.grid_index
			slot2 = slot21_0.power_grid
			slot3 = slot21_0.special_time

			for slot7 = 1, #slot0.leftRole.skill do
				slot8 = slot0.leftRole.skill[slot7]

				if tobool(slot8.special_time) == tobool(slot0.leftRole.specialTime) and slot8.power_index == slot2 and table.contains(slot8.grid_index, slot1) and slot8.atk_index then
					slot0:addRolePlaying(slot0.leftRole, Clone(slot8))
				end
			end
		end,
		createRole = function (slot0, slot1, slot2, slot3)
			local slot4, slot6, slot7, slot8, slot9, slot10, slot5_2
			slot4 = slot0:getRoleData(slot1)

			if not slot4 then
				return nil
			end

			slot5_2 = {}
			slot6 = tf(instantiate(findTF(slot0._tpl, slot4.name)))

			SetParent(slot6, slot3)

			slot6.anchoredPosition = Vector2(0, 0)
			slot6.localScale = Vector3(1, 1, 1)

			setActive(slot6, true)

			slot7 = findTF(slot6, "body")
			slot8 = findTF(slot7, "anim")
			slot9 = GetComponent(slot8, typeof(Animator))
			slot10 = GetComponent(slot8, typeof(DftAniEvent))

			slot10:SetStartEvent(function ()
				if slot5_2.startCallback then
					slot5_2.startCallback()
				end
			end)
			slot10:SetTriggerEvent(function ()
				if slot5_2.triggerCallback then
					slot5_2.triggerCallback()
				end
			end)
			slot10:SetEndEvent(function ()
				if slot5_2.endCallback then
					slot5_2.endCallback()
				end
			end)

			slot5_2.name = slot4.name
			slot5_2.tf = slot6
			slot5_2.canvasGroup = GetComponent(slot6, typeof(CanvasGroup))
			slot5_2.body = slot7
			slot5_2.animTf = slot8
			slot5_2.animator = slot9
			slot5_2.dftEvent = slot10
			slot5_2.startCallback = nil
			slot5_2.triggerCallback = nil
			slot5_2.endCallback = nil
			slot5_2.skill = slot4.skill
			slot5_2.name = slot4.name
			slot5_2.index = slot4.index
			slot5_2.actions = slot4.actions

			return slot5_2
		end,
		getRoleData = function (slot0, slot1)
			for slot5 = 1, #slot53_0 do
				if slot53_0[slot5].index == slot1 then
					return Clone(slot53_0[slot5])
				end
			end

			return nil
		end,
		setDftHandle = function (slot0, slot1, slot2, slot3, slot4)
			slot1.startCallback = slot2
			slot1.triggerCallback = slot3
			slot1.endCallback = slot4
		end,
		playAnimation = function (slot0, slot1, slot2)
			print(slot1.name .. " 执行动画 ：" .. slot2 .. "  active:" .. tostring(slot1.animator.isActiveAndEnabled) .. tostring(Time.GetTimestamp()))
			slot1.animator:Play("emptyAnimation", -1, 0)
			slot1.animator:Play(slot2, -1, 0)
		end,
		addRolePlaying = function (slot0, slot1, slot2, slot3)
			local slot13, slot14
			for slot7, slot8 in pairs(slot0.playingDatas) do
				if slot7 == slot1.name then
					if slot3 then
						slot0:applySkillData(slot8, slot2)
					else
						table.insert(slot8.skillDatas, slot2)

						if slot2.power_index > 0 and slot2.atk_index > 1 or slot2.special_trigger then
							for slot12 = #slot8.skillDatas - 1, 1, -1 do
								slot13 = slot8.skillDatas[slot12]

								if slot13.power_index == 0 and slot13.atk_index == 1 then
									slot14 = table.remove(slot8.skillDatas, slot12)

									if slot14.score then
										slot0.addScore = {
											slot0.addScore[1] + slot14.score[1],
											slot0.addScore[2] + slot14.score[2]
										}
									end
								end
							end
						end
					end
				end
			end
		end,
		applySkillData = function (slot0, slot1_2, slot2)
			local slot3, slot4, slot5
			slot1_2.inPlaying = true
			slot3 = slot1_2.role
			slot4 = slot2
			slot4 = slot4 or table.remove(slot1_2.skillDatas, 1)
			slot1_2.currentSkill = slot4
			slot1_2.actions = slot4.actions
			slot5 = slot4.anim_bool

			if slot5 then
				slot3.animator:SetBool(slot5, true)
			end

			if slot3 == slot0.leftRole and not slot4.dmg_index then
				slot0._leftRolePos:SetSiblingIndex(1)
			elseif slot3 == slot0.rightRole and not slot4.dmg_index then
				slot0._rightRolePos:SetSiblingIndex(1)
			end

			if slot4.special_end then
				slot1_2.role.specialBody = false
			elseif slot4.special_trigger then
				slot1_2.role.specialBody = true
			end

			slot1_2.actionIndex = 1

			slot0:checkAction(slot1_2, function ()
				slot1_2.inPlaying = false

				print(slot1_2.role.name .. "动画播放完毕")
			end)
		end,
		checkAction = function (slot0_2, slot1_2, slot2_2)
			local slot4, slot12, slot13
			if slot1_2.actions and slot1_2.actionIndex <= #slot1_2.actions then
				local slot3_2, slot5_2, slot6_2, slot7_2, slot8_2, slot9_2, slot10_2
				print("准备执行" .. slot1_2.actions[slot1_2.actionIndex].anim_name .. "上一个动作:" .. tostring(slot1_2.playingAction and slot1_2.playingAction.anim_name))

				slot1_2.playingAction = slot1_2.actions[slot1_2.actionIndex]
				slot1_2.actionIndex = slot1_2.actionIndex + 1
				slot3_2 = slot1_2.playingAction.anim_name
				slot4 = slot1_2.playingAction.time
				slot5_2 = slot1_2.playingAction.move
				slot6_2 = slot1_2.playingAction.over_offset
				slot7_2 = slot1_2.playingAction.camera
				slot8_2 = slot1_2.playingAction.sound_start
				slot9_2 = slot1_2.playingAction.sound_trigger
				slot10_2 = slot1_2.playingAction.sound_end
				slot12 = slot1_2.currentSkill.special_time
				slot13 = slot1_2.currentSkill.atk_index

				if slot1_2.currentSkill.special_trigger or slot12 and slot13 and slot13 >= 2 then
					slot0_2._event:emit(slot20_0, true)
				end

				if not slot4 or slot4 <= 0 then
					slot0_2:setDftHandle(slot1_2.role, function ()
						if slot8_2 then
							pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot8_2)
						end

						if slot5_2 then
							slot0_2:moveRole(slot1_2.role, slot5_2)
						end

						if slot7_2 then
							slot1_2.role.targetRole.canvasGroup.alpha = 0

							slot0_2._event:emit(slot18_0)
						end
					end, function ()
						local slot0, slot1, slot2
						if slot9_2 then
							pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot9_2)
						end

						if slot7_2 then
							slot7_2 = false
							slot1_2.role.targetRole.canvasGroup.alpha = 1

							slot0_2._event:emit(slot19_0)
						else
							slot0 = slot1_2.currentSkill.atk_index

							if slot0 then
								slot1 = slot0_2:getRoleDmgData(slot1_2.role.targetRole, slot0)

								if slot1 then
									slot0_2:addRolePlaying(slot1_2.role.targetRole, Clone(slot1), true)
								end

								slot2 = slot1_2.currentSkill.score

								if slot2 and slot1_2.role == slot0_2.leftRole then
									slot0_2._event:emit(slot15_0, math.random(slot2[1] + slot0_2.addScore[1], slot2[2] + slot0_2.addScore[2]))

									slot0_2.addScore = {
										0,
										0
									}
								end
							end
						end
					end, function ()
						if slot10_2 then
							pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot10_2)
						end

						if LeanTween.isTweening(go(slot1_2.role.tf)) then
							LeanTween.cancel(go(slot1_2.role.tf))
						end

						slot0_2._event:emit(slot20_0, false)

						if slot6_2 then
							slot1_2.role.tf.anchoredPosition = Vector2(slot1_2.role.tf.anchoredPosition.x + slot6_2.x, slot1_2.role.tf.anchoredPosition.y + slot6_2.y)
						end

						if slot1_2.currentSkill.special_trigger and slot21_0.special_time and not slot21_0.special_complete then
							slot21_0.special_complete = true
						end

						slot1_2.playingAction = nil

						slot0_2:setDftHandle(slot1_2.role, nil, nil, nil)
						print(slot1_2.role.name .. "执行 " .. slot3_2 .. "结束")
						slot0_2:checkAction(slot1_2, slot2_2)
					end)
					slot0_2:playAnimation(slot1_2.role, slot3_2)
				end

				return
			end

			if slot1_2.role == slot0_2.leftRole then
				print(slot1_2.role.name .. "队列结束")
			end

			if slot2_2 then
				slot2_2()
			end
		end,
		moveRole = function (slot0, slot1, slot2)
			if LeanTween.isTweening(go(slot1.tf)) then
				LeanTween.cancel(go(slot1.tf))
			end

			slot0._event:emit(slot14_0, {
				slot2.distance,
				slot1 == slot0.leftRole
			})
			LeanTween.move(slot1.tf, Vector3(slot2.distance.x, slot2.distance.y, 0), slot2.time):setEase(slot2.ease or LeanTweenType.linear)
		end,
		getRoleDmgData = function (slot0, slot1, slot2)
			local slot3, slot8
			slot3 = slot1.skill

			for slot7 = 1, #slot3 do
				slot8 = slot3[slot7]

				if slot8.dmg_index == slot2 and slot8.special_time == tobool(slot1.specialBody) then
					return slot8
				end
			end

			return nil
		end
	}

	slot2:ctor()

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "GridGameUI"
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:initController()
	slot0:updateMenuUI()
	slot0:openMenuUI()
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot15_0, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1)
	end)
	slot0_1:bind(slot20_0, function (slot0, slot1, slot2)
		slot0_1.ignoreTime = slot1
	end)
end

slot0_0.onEventHandle = function(slot0, slot1)
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot1 = Application.targetFrameRate or 60

	if slot1 > 60 then
		slot1 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot1, -1)
end

slot0_0.initUI = function(slot0_1)
	local slot1, slot2, slot4, slot5
	slot0_1.backSceneTf = findTF(slot0_1._tf, "scene_background")
	slot0_1.sceneTf = findTF(slot0_1._tf, "scene")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")

	setText(findTF(slot0_1._tf, "ui/gameUI/top/time"), i18n("mini_game_time"))
	setText(findTF(slot0_1._tf, "ui/gameUI/top/scoreDesc"), i18n("mini_game_score"))
	setText(findTF(slot0_1._tf, "pop/LeaveUI/ad/desc"), i18n("mini_game_leave"))
	setText(findTF(slot0_1._tf, "pop/pauseUI/ad/desc"), i18n("mini_game_pause"))
	setText(findTF(slot0_1._tf, "pop/SettleMentUI/ad/currentTextDesc"), i18n("mini_game_cur_score"))
	setText(findTF(slot0_1._tf, "pop/SettleMentUI/ad/highTextDesc"), i18n("mini_game_high_score"))

	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))
	slot1 = slot0_1.countDft

	slot1:SetTriggerEvent(function ()
	end)

	slot1 = slot0_1.countDft

	slot1:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:gameStart()
	end)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1:onGameOver()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	onButton(slot0_1, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	slot4 = function()
		setActive(slot0_1.settlementUI, false)
		slot0_1:openMenuUI()
	end

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), slot4, SFX_CANCEL)

	slot0_1.selectedUI = findTF(slot0_1._tf, "pop/selectedUI")
	slot0_1.leftSelectRole = {}

	for slot4 = 1, #slot33_0 do
		local slot6_1
		slot5 = findTF(slot0_1.selectedUI, "ad/leftRole/role" .. slot33_0[slot4])
		slot6_1 = slot33_0[slot4]

		onButton(slot0_1, slot5, function ()
			if slot32_0 == slot6_1 then
				slot32_0 = slot31_0
			end

			slot31_0 = slot6_1

			slot0_1:updateSelectedUI()
		end, SFX_CONFIRM)
		table.insert(slot0_1.leftSelectRole, {
			id = slot6_1,
			tf = slot5
		})
	end

	slot4 = function()
		setActive(slot0_1.selectedUI, false)
	end

	onButton(slot0_1, findTF(slot0_1.selectedUI, "close"), slot4, SFX_CANCEL)

	slot0_1.rightSelectRole = {}

	for slot4 = 1, #slot34_0 do
		local slot6_1_1
		slot5 = findTF(slot0_1.selectedUI, "ad/rightRole/role" .. slot34_0[slot4])
		slot6_1_1 = slot34_0[slot4]

		onButton(slot0_1, slot5, function ()
			if slot31_0 == slot6_1_1 then
				slot31_0 = slot32_0

				if not table.contains(slot33_0, slot31_0) then
					for slot3, slot4 in ipairs(slot33_0) do
						if slot4 ~= slot6_1_1 then
							slot31_0 = slot4
						end
					end
				end
			end

			slot32_0 = slot6_1_1

			slot0_1:updateSelectedUI()
		end, SFX_CONFIRM)
		table.insert(slot0_1.rightSelectRole, {
			id = slot6_1_1,
			tf = slot5
		})
	end

	onButton(slot0_1, findTF(slot0_1.selectedUI, "ad/btnOk"), function ()
		setActive(slot0_1.selectedUI, false)
		setActive(slot0_1.menuUI, false)
		slot0_1:readyStart()
	end, SFX_CONFIRM)
	setActive(slot0_1.selectedUI, false)

	slot0_1.menuUI = findTF(slot0_1._tf, "pop/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = slot0_1:getGameTotalTime()

	scrollTo(slot0_1.battleScrollRect, 0, 1 - (slot0_1:getGameUsedTimes() - 4 < 0 and 0 or slot0_1:getGameUsedTimes() - 4) / (slot0_1.totalTimes - 4))
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowUp"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowDown"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ssss_game_tip.tip
		})
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		local slot0, slot1, slot2, slot3
		slot0 = slot0_1:getGameUsedTimes()
		slot0 = slot0 or 0
		slot1 = slot0_1:getGameTimes() or 0

		if slot0 >= #slot35_0 and slot0_1.selectedUI then
			slot0_1:updateSelectedUI()
			setActive(slot0_1.selectedUI, true)
		else
			slot2 = nil
			slot2 = slot0 == 0 and 1 or slot1 > 0 and slot0 + 1 or slot0

			if slot2 > #slot35_0 then
				slot2 = #slot35_0
			end

			slot3 = slot35_0[slot2]
			slot31_0 = slot3[1]
			slot32_0 = slot3[2]

			setActive(slot0_1.menuUI, false)
			slot0_1:readyStart()
		end
	end, SFX_CONFIRM)

	slot2 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}

	for slot6 = 1, 7 do
		local slot7_1
		slot7_1 = tf(instantiate(slot2))
		slot7_1.name = "battleItem_" .. slot6

		setParent(slot7_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))
		GetSpriteFromAtlasAsync("ui/gridgameui_atlas", "battleDesc" .. slot6, function (slot0)
			setImageSprite(findTF(slot7_1, "state_open/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_clear/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_current/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_closed/buttomDesc"), slot0, true)
		end)
		setActive(slot7_1, true)
		table.insert(slot0_1.battleItems, slot7_1)
	end

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.initGameUI = function(slot0_1)
	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")

	onButton(slot0_1, findTF(slot0_1.gameUI, "topRight/btnStop"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.pauseUI, true)
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.leaveUI, true)
	end)

	slot0_1.gameTimeS = findTF(slot0_1.gameUI, "top/time/s")
	slot0_1.scoreTf = findTF(slot0_1.gameUI, "top/score")
	slot0_1.scoreAnimTf = findTF(slot0_1._tf, "sceneContainer/scene_front/scoreAnim")
	slot0_1.scoreAnimTextTf = findTF(slot0_1._tf, "sceneContainer/scene_front/scoreAnim/text")

	setActive(slot0_1.scoreAnimTf, false)
end

slot0_0.initController = function(slot0)
	slot0.boxController = slot54_0(findTF(slot0.gameUI, "box"), slot0)
	slot0.specialController = slot56_0(findTF(slot0.gameUI, "specialPower"), findTF(slot0.gameUI, "successPower"), slot0)
	slot0.bgController = slot57_0(findTF(slot0._tf, "sceneContainer"), slot0.gameUI, slot0)
	slot0.roleController = slot58_0(findTF(slot0._tf, "sceneContainer/scene"), slot0)
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor then
		-- Nothing
	end
end

slot0_0.updateSelectedUI = function(slot0)
	local slot5
	for slot4 = 1, #slot0.leftSelectRole do
		slot5 = slot0.leftSelectRole[slot4]

		if slot31_0 == slot5.id then
			setActive(findTF(slot5.tf, "selected"), true)
			setActive(findTF(slot5.tf, "unSelected"), false)
		else
			setActive(findTF(slot5.tf, "selected"), false)
			setActive(findTF(slot5.tf, "unSelected"), true)
		end
	end

	for slot4 = 1, #slot0.rightSelectRole do
		slot5 = slot0.rightSelectRole[slot4]

		if slot32_0 == slot5.id then
			setActive(findTF(slot5.tf, "selected"), true)
			setActive(findTF(slot5.tf, "unSelected"), false)
		else
			setActive(findTF(slot5.tf, "selected"), false)
			setActive(findTF(slot5.tf, "unSelected"), true)
		end
	end
end

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0:getGameUsedTimes()

	if slot1 and slot1 >= 7 then
		setActive(findTF(slot0.menuUI, "btnStart/free"), true)
	else
		setActive(findTF(slot0.menuUI, "btnStart/free"), false)
	end

	slot2 = slot0:getGameTimes()

	for slot6 = 1, #slot0.battleItems do
		setActive(findTF(slot0.battleItems[slot6], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_current"), false)

		if slot6 <= slot1 then
			setActive(findTF(slot0.battleItems[slot6], "state_clear"), true)
		elseif slot6 == slot1 + 1 and slot2 >= 1 then
			setActive(findTF(slot0.battleItems[slot6], "state_current"), true)
		elseif slot1 < slot6 and slot6 <= slot1 + slot2 then
			setActive(findTF(slot0.battleItems[slot6], "state_open"), true)
		else
			setActive(findTF(slot0.battleItems[slot6], "state_closed"), true)
		end
	end

	slot0.totalTimes = slot0:getGameTotalTime()
	slot4 = 1 - (slot0:getGameUsedTimes() - 3 < 0 and 0 or slot0:getGameUsedTimes() - 3) / (slot0.totalTimes - 4)

	if slot4 > 1 then
		slot4 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot4)
	setActive(findTF(slot0.menuUI, "btnStart/tip"), slot2 > 0)
	slot0:CheckGet()
end

slot0_0.CheckGet = function(slot0)
	setActive(findTF(slot0.menuUI, "got"), false)

	if slot0:getUltimate() and slot0:getUltimate() ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	end

	if slot0:getUltimate() == 0 then
		if slot0:getGameUsedTimes() < slot0:getGameTotalTime() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
end

slot0_0.openMenuUI = function(slot0)
	local slot1
	setActive(findTF(slot0._tf, "sceneContainer/scene_front"), false)
	setActive(findTF(slot0._tf, "sceneContainer/scene_background"), false)
	setActive(findTF(slot0._tf, "sceneContainer/scene"), false)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
	setActive(slot0.selectedUI, false)
	slot0:updateMenuUI()

	slot1 = slot0:getBGM()
	slot1 = slot1 or (not pg.CriMgr.GetInstance():IsDefaultBGM() or pg.voice_bgm.NewMainScene.default_bgm) and pg.voice_bgm.NewMainScene.bgm

	if slot0.bgm ~= slot1 then
		slot0.bgm = slot1

		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1)
	end
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneTf, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.menuUI, false)
	setActive(slot0.gameUI, false)
	setActive(slot0.selectedUI, false)
end

slot0_0.readyStart = function(slot0)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_0)

	if slot1_0 and slot0.bgm ~= slot1_0 then
		slot0.bgm = slot1_0

		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1_0)
	end
end

slot0_0.gameStart = function(slot0)
	setActive(findTF(slot0._tf, "sceneContainer/scene_front"), true)
	setActive(findTF(slot0._tf, "sceneContainer/scene_background"), true)
	setActive(findTF(slot0._tf, "sceneContainer/scene"), true)
	setActive(slot0.scoreAnimTf, false)
	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.playerPosIndex = 2
	slot0.gameStepTime = 0
	slot0.gameTime = slot5_0
	slot0.ignoreTime = false

	slot0.boxController:start()
	slot0.specialController:start()
	slot0.bgController:start()
	slot0.roleController:start()
	slot0:updateGameUI()
	slot0:timerStart()
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.getGameUsedTimes = function(slot0)
	return slot0:GetMGHubData().usedtime
end

slot0_0.getUltimate = function(slot0)
	return slot0:GetMGHubData().ultimate
end

slot0_0.getGameTotalTime = function(slot0)
	return slot0:GetMGHubData():getConfig("reward_need")
end

slot0_0.changeSpeed = function(slot0, slot1)
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	if not slot0.ignoreTime then
		slot0.gameTime = slot0.gameTime - Time.deltaTime

		if slot0.gameTime < 0 then
			slot0.gameTime = 0
		end

		slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime
	end

	slot0.boxController:step()
	slot0.specialController:step()
	slot0.bgController:step()
	slot0.roleController:step()
	slot0:updateGameUI()

	if slot0.gameTime <= 0 then
		slot0:onGameOver()

		return
	end
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.updateGameUI = function(slot0)
	setText(slot0.scoreTf, slot0.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot0.gameTime))
end

slot0_0.addScore = function(slot0, slot1)
	setActive(slot0.scoreAnimTf, false)
	setActive(slot0.scoreAnimTf, true)
	setText(slot0.scoreAnimTextTf, "+" .. tostring(slot1))

	slot0.scoreNum = slot0.scoreNum + slot1

	if slot0.scoreNum < 0 then
		slot0.scoreNum = 0
	end
end

slot0_0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)

	if slot0_1.roleController then
		slot0_1.roleController:clear()
	end

	if slot0_1.bgController then
		slot0_1.bgController:clear()
	end

	LeanTween.delayedCall(go(slot0_1._tf), 0.1, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showSettlement()
	end))
end

slot0_0.showSettlement = function(slot0)
	local slot2, slot3, slot4, slot6
	setActive(slot0.settlementUI, true)
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0:GetMGData():GetRuntimeData("elements")
	slot3 = slot0.scoreNum

	if slot2 and true then
		slot4 = #slot2 > 0 and slot2[1]

		if not slot4 then
			slot4 = 0
		end
	end

	setActive(findTF(slot0.settlementUI, "ad/new"), slot4 < slot3)

	if slot4 <= slot3 then
		slot4 = slot3

		slot0:StoreDataToServer({
			slot4
		})
	end

	slot6 = findTF(slot0.settlementUI, "ad/currentText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot4)
	setText(slot6, slot3)

	if slot0:getGameTimes() and slot0:getGameTimes() > 0 then
		slot0.sendSuccessFlag = true

		slot0:SendSuccess(0)
	end
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	setActive(slot0.leaveUI, false)
	slot0:changeSpeed(1)
	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
	slot0:changeSpeed(0)
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0.settlementFlag then
			return
		end

		if isActive(slot0.pauseUI) then
			setActive(slot0.pauseUI, false)
		end

		slot0:stopGame()
		setActive(slot0.leaveUI, true)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	if slot0._tf and LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	Time.timeScale = 1
	slot0.timer = nil
end

return slot0_0
