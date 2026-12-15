local slot4, slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot48, slot54, slot61, slot62, slot63, slot72, slot73, slot75, slot76, slot78, slot79, slot81, slot82, slot84, slot85, slot0_0, slot1_0, slot2_0, slot3_0, slot6_0, slot7_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot46_0, slot47_0, slot49_0, slot50_0, slot51_0, slot52_0, slot53_0, slot55_0, slot56_0, slot57_0, slot58_0, slot59_0, slot60_0, slot64_0, slot65_0, slot66_0, slot67_0, slot68_0, slot69_0, slot70_0, slot71_0, slot87_0, slot88_0, slot89_0, slot90_0, slot91_0, slot92_0
slot0_0 = class("GridGameReView", import("..BaseMiniGameView"))
slot1_0 = false
slot2_0 = "battle-boss-4"
slot3_0 = "event:/ui/ddldaoshu2"
slot4 = "event:/ui/niujiao"
slot5 = "event:/ui/taosheng"
slot6_0 = "ui/minigameui/gridgameui_atlas"
slot7_0 = 60
slot8 = "mini_game_time"
slot9 = "mini_game_score"
slot10 = "mini_game_leave"
slot11 = "mini_game_pause"
slot12 = "mini_game_cur_score"
slot13 = "mini_game_high_score"
slot14_0 = "event grid combo"
slot15_0 = "event grid trigger"
slot16_0 = "event move role"
slot17_0 = "event add score"
slot18_0 = "event role special"
slot19_0 = "event special end"
slot20_0 = "event camera in"
slot21_0 = "event camedra out"
slot22_0 = "event ignore time"
slot23_0 = {
	power_grid = 0,
	grid_index = 0,
	special_time = false,
	special_complete = false
}
slot24_0 = 12
slot25_0 = 0.3
slot26_0 = Vector2(138, 150)
slot27_0 = 2500
slot28_0 = 0
slot29_0 = 100
slot30_0 = 1
slot31_0 = 2
slot32_0 = 3
slot33_0 = {
	{
		id = 1,
		name = "red",
		index = 1
	},
	{
		id = 2,
		name = "yellow",
		index = 2
	},
	{
		id = 3,
		name = "blue",
		index = 3
	},
	[999] = {
		id = 999,
		name = "color",
		index = 999
	}
}
slot34_0 = {
	1,
	2,
	3
}
slot35_0 = {
	{
		rule = slot30_0
	},
	{
		id = 999,
		rule = slot31_0
	},
	{
		rule = slot32_0
	}
}
slot36_0 = {
	{
		index = 1,
		name = "red",
		max = 1000
	},
	{
		index = 2,
		name = "yellow",
		max = 1000
	},
	{
		index = 3,
		name = "blue",
		max = 1000
	}
}
slot37_0 = 0.5
slot38_0 = 50
slot39_0 = 3
slot40_0 = 150
slot41_0 = 1.5
slot42_0 = 500
slot43_0 = 260
slot44_0 = 50
slot45_0 = 3400
slot46_0 = 5
slot47_0 = 4
slot48 = {
	1,
	2,
	3,
	4,
	5
}
slot49_0 = {
	{
		1,
		5
	}
}
slot50_0 = {
	1,
	2,
	5
}
slot51_0 = {
	1,
	2,
	5,
	3,
	4
}
slot52_0 = {
	{
		5,
		4
	},
	{
		2,
		4
	},
	{
		5,
		3
	},
	{
		1,
		3
	},
	{
		1,
		4
	},
	{
		2,
		3
	},
	{
		5,
		4
	}
}
slot53_0 = {
	2,
	1,
	1,
	2,
	2,
	1,
	2
}
slot54 = {}
slot55_0 = 7
slot56_0 = Vector2(0, 0)
slot57_0 = 0.07
slot58_0 = 0.3
slot59_0 = 0.5
slot60_0 = 5
slot61 = "sound start"
slot62 = "sound trigger"
slot63 = "sound end"
slot64_0 = {
	"bg00",
	"bg01",
	"bg02",
	"bg03",
	"bg04",
	"bg10",
	"bg11",
	"bg12",
	"bg13",
	"bg14"
}
slot65_0 = {
	"bg00",
	"bg01",
	"bg02",
	"bg03",
	"bg04"
}
slot66_0 = {
	"bg10",
	"bg11",
	"bg12",
	"bg13",
	"bg14"
}
slot67_0 = 0
slot68_0 = 1
slot69_0 = 2
slot70_0 = slot68_0
slot71_0 = {
	{
		rate = 0.05,
		source = "scene_background/bg00",
		type = slot68_0
	},
	{
		rate = 0.1,
		source = "scene_background/bg01",
		type = slot68_0
	},
	{
		rate = 0.2,
		source = "scene_background/bg02",
		type = slot68_0
	},
	{
		rate = 0.8,
		source = "scene_background/bg03",
		type = slot68_0
	},
	{
		rate = 0.05,
		source = "scene_background/bg10",
		type = slot69_0
	},
	{
		rate = 0.1,
		source = "scene_background/bg11",
		type = slot69_0
	},
	{
		rate = 0.2,
		source = "scene_background/bg12",
		type = slot69_0
	},
	{
		rate = 0.8,
		source = "scene_background/bg13",
		type = slot69_0
	},
	{
		rate = 1.2,
		source = "scene_front/bg04",
		type = slot68_0
	},
	{
		rate = 1.2,
		source = "scene_front/bg14",
		type = slot69_0
	},
	{
		rate = 1,
		source = "scene/rolePos",
		type = slot67_0
	}
}
slot72 = {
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
slot73 = {
	n_Move_R = {
		time = 0,
		anim_name = slot72.n_MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0)
		}
	},
	n_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot72.n_Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Move_L = {
		time = 0,
		anim_name = slot72.n_MoveL,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Skill_1 = {
		sound_trigger = "jiguang",
		time = 0,
		anim_name = slot72.n_Skill_1
	},
	n_Skill_2 = {
		sound_trigger = "guangjian",
		time = 0,
		anim_name = slot72.n_Skill_2,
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
		anim_name = slot72.n_Skill_3
	},
	n_Combine = {
		camera = true,
		sound_start = "bianshen",
		time = 0,
		anim_name = slot72.n_Combine
	},
	n_DMG = {
		time = 0,
		anim_name = slot72.n_DMG,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_DMG_S = {
		time = 0,
		anim_name = slot72.n_DMG
	},
	n_DMG_Back_R = {
		time = 0,
		anim_name = slot72.n_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Neutral = {
		time = 0,
		anim_name = slot72.n_Neutral
	},
	c_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot72.c_Atk,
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
		anim_name = slot72.c_Skill_1
	},
	c_Dmg = {
		time = 0,
		anim_name = slot72.c_Dmg,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Dmg_S = {
		time = 0,
		anim_name = slot72.c_Dmg
	},
	c_MoveL = {
		time = 0,
		anim_name = slot72.c_MoveL,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	c_MoveR = {
		time = 0,
		anim_name = slot72.c_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0)
		}
	},
	c_DMG_Back_R = {
		time = 0,
		anim_name = slot72.c_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	c_Neutral = {
		time = 0,
		anim_name = slot72.c_Neutral
	}
}
slot75 = {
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
slot76 = {
	n_Move_R = {
		time = 0,
		anim_name = slot75.n_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(500, 0, 0)
		}
	},
	n_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot75.n_Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Move_L = {
		time = 0,
		anim_name = slot75.n_MoveL,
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
		anim_name = slot75.n_Skill_1,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0)
		}
	},
	n_Skill_2 = {
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot75.n_Skill_2
	},
	n_Skill_3 = {
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot75.n_Skill_3,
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
		anim_name = slot75.n_Combine
	},
	n_DMG = {
		time = 0,
		anim_name = slot75.n_DMG,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_DMG_S = {
		time = 0,
		anim_name = slot75.n_DMG
	},
	n_DMG_Back_R = {
		time = 0,
		anim_name = slot75.n_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Neutral = {
		time = 0,
		anim_name = slot75.n_Neutral
	},
	c_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot75.c_Atk,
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
		anim_name = slot75.c_Skill_1
	},
	c_Dmg = {
		time = 0,
		anim_name = slot75.c_Dmg,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Dmg_S = {
		time = 0,
		anim_name = slot75.c_Dmg
	},
	c_MoveL = {
		time = 0,
		anim_name = slot75.c_MoveL,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_MoveR = {
		time = 0,
		anim_name = slot75.c_MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_DMG_Back_R = {
		time = 0,
		anim_name = slot75.c_MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Neutral = {
		time = 0,
		anim_name = slot75.c_Neutral
	}
}
slot78 = {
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
slot79 = {
	n_Move_R = {
		time = 0,
		anim_name = slot78.n_MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0)
		}
	},
	n_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot78.n_Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_Move_L = {
		time = 0,
		anim_name = slot78.n_MoveL,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Skill_1 = {
		sound_trigger = "jiguang",
		time = 0,
		anim_name = slot78.n_Skill_1
	},
	n_Skill_2 = {
		sound_trigger = "guangjian",
		time = 0,
		anim_name = slot78.n_Skill_2,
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
		anim_name = slot78.n_Skill_3
	},
	n_Combine = {
		sound_start = "bianshen",
		time = 0,
		camera = true,
		anim_name = slot78.n_Combine,
		camera_pos = Vector2(0, 0)
	},
	n_DMG = {
		time = 0,
		anim_name = slot78.n_DMG,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	n_DMG_S = {
		time = 0,
		anim_name = slot78.n_DMG
	},
	n_DMG_Back_R = {
		time = 0,
		anim_name = slot78.n_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	n_Neutral = {
		time = 0,
		anim_name = slot78.n_Neutral
	},
	c_Atk = {
		sound_trigger = "taosheng",
		time = 0,
		anim_name = slot78.c_Atk,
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
		anim_name = slot78.c_Skill_1
	},
	c_Dmg = {
		time = 0,
		anim_name = slot78.c_Dmg,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	c_Dmg_S = {
		time = 0,
		anim_name = slot78.c_Dmg
	},
	c_MoveL = {
		time = 0,
		anim_name = slot78.c_MoveL,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	c_MoveR = {
		time = 0,
		anim_name = slot78.c_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(650, 0, 0)
		}
	},
	c_DMG_Back_R = {
		time = 0,
		anim_name = slot78.c_MoveR,
		move = {
			time = 0.2,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0)
		}
	},
	c_Neutral = {
		time = 0,
		anim_name = slot78.c_Neutral
	}
}
slot81 = {
	Neutral = "Neutral",
	MoveL = "MoveL",
	Skill_2 = "skill_2",
	Atk = "ATK",
	Skill_1 = "skill_1",
	DMG = "DMG",
	MoveR = "MoveR"
}
slot82 = {
	Move_R = {
		time = 0,
		anim_name = slot81.MoveR,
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
		anim_name = slot81.Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	Move_L = {
		time = 0,
		anim_name = slot81.MoveL,
		move = {
			time = 0.4,
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	Skill_1 = {
		sound_trigger = "jiguang",
		time = 0,
		anim_name = slot81.Skill_1
	},
	Skill_2 = {
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot81.Skill_2,
		over_offset = Vector2(115, 0)
	},
	DMG = {
		time = 0,
		anim_name = slot81.DMG,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	DMG_Back_R = {
		time = 0,
		anim_name = slot81.MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	DMG_S = {
		time = 0,
		anim_name = slot81.DMG
	},
	Neutral = {
		time = 0,
		anim_name = slot81.Neutral
	}
}
slot84 = {
	Neutral = "Neutral",
	MoveL = "MoveL",
	Skill_2 = "skill_2",
	Atk = "ATK",
	Skill_1 = "skill_1",
	DMG = "DMG",
	MoveR = "MoveR"
}
slot85 = {
	Move_R = {
		time = 0,
		anim_name = slot84.MoveR,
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
		anim_name = slot84.Atk,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(600, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	Move_L = {
		time = 0,
		anim_name = slot84.MoveL,
		move = {
			time = 0.4,
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	Skill_1 = {
		sound_trigger = "jiguang",
		time = 0,
		anim_name = slot84.Skill_1
	},
	Skill_2 = {
		sound_trigger = "baozha2",
		time = 0,
		anim_name = slot84.Skill_2,
		over_offset = Vector2(264, 0)
	},
	DMG = {
		time = 0,
		anim_name = slot84.DMG,
		move = {
			time = 0.3,
			distance_m = Vector3(-150, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	DMG_Back_R = {
		time = 0,
		anim_name = slot84.MoveR,
		move = {
			time = 0.3,
			start = Vector2(0, 0),
			distance = Vector3(0, 0, 0),
			ease = LeanTweenType.easeOutCirc
		}
	},
	DMG_S = {
		time = 0,
		anim_name = slot84.DMG
	},
	Neutral = {
		time = 0,
		anim_name = slot84.Neutral
	}
}
slot87_0 = {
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
					slot73.n_Atk,
					slot73.n_Move_L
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
					slot73.n_Skill_1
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
					slot73.n_Skill_2,
					slot73.n_Move_L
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
					slot73.n_Skill_3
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
					slot73.n_DMG,
					slot73.n_DMG_Back_R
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
					slot73.n_DMG_S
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
					slot73.n_DMG_Back_R
				}
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot73.n_DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot73.n_DMG_Back_R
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
					slot73.n_Combine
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
					slot73.c_Atk,
					slot73.c_MoveL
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
					slot73.c_Skill_1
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
					slot73.c_Skill_1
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
					slot73.c_Skill_1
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
					slot73.c_Dmg,
					slot73.c_DMG_Back_R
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
					slot73.c_Dmg_S
				}
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot73.c_DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot73.c_DMG_Back_R
				}
			}
		},
		actions = slot73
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
					slot76.n_Atk,
					slot76.n_Move_L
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
					slot76.n_Move_R,
					slot76.n_Skill_1,
					slot76.n_Move_L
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
					slot76.n_Skill_2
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
					slot76.n_Skill_3,
					slot76.n_Move_L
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
					slot76.n_DMG,
					slot76.n_DMG_Back_R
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
					slot76.n_DMG_S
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
					slot76.n_DMG_Back_R
				}
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot76.n_DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot76.n_DMG_Back_R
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
					slot76.n_Combine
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
					slot76.c_Atk,
					slot76.c_MoveL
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
					slot76.c_Skill_1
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
					slot76.c_Skill_1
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
					slot76.c_Skill_1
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
					slot76.c_Dmg,
					slot76.c_DMG_Back_R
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
					slot76.c_Dmg_S
				}
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot76.c_DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot76.c_DMG_Back_R
				}
			}
		},
		actions = slot76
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
					slot82.Atk,
					slot82.Move_L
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
					slot82.Skill_1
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
					slot82.Move_R,
					slot82.Skill_2,
					slot82.Move_L
				}
			},
			{
				dmg_index = 2,
				name = "DMG",
				special_time = false,
				actions = {
					slot82.DMG,
					slot82.DMG_Back_R
				}
			},
			{
				dmg_index = 1,
				name = "DMG_Stand",
				special_time = false,
				actions = {
					slot82.DMG_S
				}
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot82.DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot82.DMG_Back_R
				}
			}
		},
		actions = slot82
	},
	{
		index = 4,
		name = "enemy2",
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
					slot85.Atk,
					slot85.Move_L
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
					slot85.Skill_1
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
					slot85.Skill_2,
					slot85.Move_L
				}
			},
			{
				dmg_index = 2,
				name = "DMG",
				special_time = false,
				actions = {
					slot85.DMG,
					slot85.DMG_Back_R
				}
			},
			{
				dmg_index = 1,
				name = "DMG_Stand",
				special_time = false,
				actions = {
					slot85.DMG_S
				}
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot85.DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot85.DMG_Back_R
				}
			}
		},
		actions = slot85
	},
	{
		name = "role3",
		index = 5,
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
					slot79.n_Atk,
					slot79.n_Move_L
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
					slot79.n_Skill_1
				}
			},
			{
				name = "skill2",
				power_index = 2,
				special_time = false,
				atk_index = 3,
				score = {
					500,
					500
				},
				grid_index = {
					2
				},
				actions = {
					slot79.n_Skill_2,
					slot79.n_Move_L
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
					slot79.n_Skill_3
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
					slot79.n_DMG,
					slot79.n_DMG_Back_R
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
					slot79.n_DMG_S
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
					slot79.n_DMG_Back_R
				},
				anim_init_pos = Vector2(586, 471)
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot79.DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot79.DMG_Back_R
				}
			},
			{
				power_index = 0,
				name = "Combine",
				special_trigger = true,
				anim_bool = "special",
				special_time = true,
				grid_index = {
					1,
					2,
					3
				},
				actions = {
					slot79.n_Combine
				},
				anim_trigger_pos = Vector2(-58, 350),
				anim_end_pos = Vector2(225, 471)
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
					slot79.c_Atk,
					slot79.c_MoveL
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
					slot79.c_Skill_1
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
					slot79.c_Skill_1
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
					slot79.c_Skill_1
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
					slot79.c_Dmg,
					slot79.c_DMG_Back_R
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
					slot79.c_Dmg_S
				}
			},
			{
				dmg_index = 3,
				name = "DMGN",
				special_time = false,
				actions = {
					slot79.DMG
				}
			},
			{
				name = "DMG_BACK",
				special_time = false,
				dmg_back = true,
				actions = {
					slot79.DMG_Back_R
				}
			}
		},
		actions = slot79,
		anim_init_pos = Vector2(586, 411)
	}
}

slot88_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			local slot4, slot5
			slot0_2._boxTf = slot0_1
			slot0_2._event = slot1_1

			slot4 = function()
				local slot0, slot1
				slot0 = slot23_0.power_grid

				if slot0 and slot0 > 0 and slot35_0[slot0] then
					slot1 = slot35_0[slot0]

					table.insert(slot0_2.ruleGridList, {
						id = slot1.id and slot1.id or slot0,
						rule = slot1.rule
					})
				end
			end

			slot0_2._event:bind(slot15_0, slot4)

			slot0_2._gridEffect = findTF(slot0_2._boxTf, "effectGrid")
			slot0_2._content = findTF(slot0_2._boxTf, "viewport/content")
			slot0_2.tplGrid = findTF(slot0_1, "tplGrid")

			setActive(slot0_2.tplGrid, false)

			slot0_2.grids = {}
			slot0_2.effects = {}
			slot0_2.combo = 0
			slot0_2.ruleGridList = {}

			for slot4 = 1, slot24_0 do
				slot5 = tf(instantiate(slot0_2._gridEffect))

				setParent(slot5, slot0_2._content)
				setActive(slot5, false)

				slot5.anchoredPosition = Vector2(slot26_0.x * slot4 - slot26_0.x / 2, slot26_0.y / 2)

				table.insert(slot0_2.effects, slot5)
			end
		end,
		start = function (slot0)
			slot0.comboCheck = false

			slot0:initGrids(false)

			for slot4 = 1, #slot0.effects do
				setActive(slot0.effects[slot4], false)
			end
		end,
		step = function (slot0_2)
			local slot1, slot2, slot3, slot6, slot8, slot9, slot10, slot11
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

				if not slot6.moveAble then
					slot1 = slot1 or true
					slot8 = (slot5 - 1) * slot26_0.x

					if slot8 < slot6.tf.anchoredPosition.x then
						slot6.tf.anchoredPosition = Vector2(slot6.tf.anchoredPosition.x - slot6.speed * Time.deltaTime, 0)

						if slot6.speed < slot27_0 then
							slot6.speed = slot6.speed + slot29_0
						end
					end

					if slot6.tf.anchoredPosition.x <= slot8 then
						slot6.speed = 0
						slot6.moveAble = true

						if slot6.tf.anchoredPosition.x < slot8 then
							slot6.tf.anchoredPosition = Vector2(slot8, 0)
						end
					end
				end

				if not slot6.eventAble then
					GetComponent(slot6.tf, typeof(EventTriggerListener)):AddPointDownFunc(function ()
						local slot0, slot1, slot2
						if slot0_2.comboCheck == false then
							slot0, slot1 = slot0_2:triggerDownGrid(slot7_2)

							if #slot0 >= 2 then
								slot0_2.comboCheck = true
								slot2 = slot0_2:getGridDouble(slot0)

								slot0_2:takeAwayGrid(slot0)
								slot0_2:insertGrids()

								for slot6 = 1, #slot1 do
									slot0_2._event:emit(slot14_0, {
										series = slot1[slot6].count,
										combo = slot0_2.combo,
										index = slot1[slot6].index,
										double = slot2
									})
								end

								slot0_2.combo = slot0_2.combo + 1
							else
								slot0_2.comboCheck = true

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

			if not slot1 and slot0_2.comboCheck then
				slot2 = slot0_2:getSeriesGrids()

				if #slot2 > 0 then
					slot3 = {}

					for slot7 = 1, #slot2 do
						slot8 = slot2[slot7].series
						slot9 = slot2[slot7].index
						slot10 = slot2[slot7].double

						for slot14 = 1, #slot8 do
							table.insert(slot3, slot8[slot14])
						end

						slot11 = slot0_2:getGridDouble(slot8)

						slot0_2._event:emit(slot14_0, {
							series = #slot8,
							combo = slot0_2.combo,
							index = slot9,
							double = slot11
						})
					end

					slot0_2:clearGridSeriesAble()
					slot0_2:takeAwayGrid(slot3)
					slot0_2:insertGrids()

					slot0_2.comboCheck = true
					slot0_2.combo = slot0_2.combo + 1
				else
					slot0_2.comboCheck = false
					slot0_2.combo = 0
				end
			end
		end,
		getGridDouble = function (slot0, slot1)
			for slot5 = 1, #slot1 do
				if slot0.grids[slot5] and slot0.grids[slot5].rule == slot32_0 then
					return true
				end
			end

			return false
		end,
		clear = function (slot0)
			for slot4 = 1, #slot0.grids do
				if slot0.grids[slot4].tf then
					destroy(slot0.grids[slot4].tf)
				end
			end

			slot0.grids = {}
			slot0.gridCreateIndex = 1
			slot0.ruleGridList = {}
		end,
		clearGridSeriesAble = function (slot0)
			for slot4 = 1, #slot0.grids do
				if slot0.grids[slot4].seriesAble then
					slot0.grids[slot4].seriesAble = false
				end
			end
		end,
		getSeriesGrids = function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8
			slot1 = {}
			slot2 = nil
			slot3 = {}
			slot4 = {}
			slot5, slot6 = nil
			slot7 = 0
			slot8 = false

			for slot12 = 1, #slot0.grids do
				if slot6 and slot6 == slot0.grids[slot12].index then
					slot7 = slot7 + 1
				elseif slot0.grids[slot12].rule == slot31_0 then
					slot7 = slot7 + 1
				elseif slot8 then
					slot6 = slot0.grids[slot12].index
					slot8 = false
				else
					if slot7 >= 3 and slot0:checkGridComboFlag(slot4) then
						table.insert(slot1, {
							series = slot4,
							index = slot6
						})
					end

					slot5 = slot0.grids[slot12]
					slot6 = slot5.index
					slot7 = 1
					slot8 = slot5.rule == slot31_0
					slot4 = {}
				end

				table.insert(slot4, slot12)

				if slot12 == #slot0.grids and #slot4 >= 3 and slot0:checkGridComboFlag(slot4) then
					table.insert(slot1, {
						series = slot4,
						index = slot6
					})

					slot4 = {}
				end
			end

			return slot1
		end,
		checkGridComboFlag = function (slot0, slot1)
			for slot5 = 1, #slot1 do
				if slot0.grids[slot1[slot5]].seriesAble and slot5 ~= #slot1 then
					return true
				end
			end

			return false
		end,
		insertGrids = function (slot0)
			local slot1
			slot1 = slot24_0 - #slot0.grids

			for slot5 = 1, slot1 do
				table.insert(slot0.grids, slot0:createGridData())
			end

			if slot0:checkGridsMatchAble() then
				slot0:instiateGrids(true)
			else
				slot0:initGrids(true)
			end

			slot0:changeAbleGrids()
		end,
		changeAbleGrids = function (slot0)
			for slot4 = 1, #slot0.grids do
				slot0.grids[slot4].moveAble = false
				slot0.grids[slot4].eventAble = false
				slot0.grids[slot4].speed = slot28_0
			end
		end,
		takeAwayGrid = function (slot0, slot1)
			local slot2, slot3, slot7
			table.sort(slot1, function (slot0, slot1)
				return slot0 <= slot1
			end)

			slot0.takeAwayTime = slot25_0
			slot2 = {}
			slot3 = slot1[1] - 1

			if slot3 > 0 then
				slot0.grids[slot3].seriesAble = true
			end

			slot7 = "xiaochu"

			pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot7)

			for slot7 = #slot1, 1, -1 do
				table.insert(slot2, table.remove(slot0.grids, slot1[slot7]))
				setActive(slot0.effects[slot1[slot7]], false)
				setActive(slot0.effects[slot1[slot7]], true)
			end

			for slot7 = 1, #slot2 do
				destroy(slot2[slot7].tf)

				slot2[slot7] = 0
			end

			slot2 = {}
		end,
		triggerDownGrid = function (slot0, slot1)
			local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot19
			slot2 = slot0.grids[slot1]
			slot3 = nil
			slot4 = slot2.rule
			slot5 = {}
			slot6 = {}

			if slot4 ~= slot31_0 then
				slot5 = {
					slot1
				}
				slot3 = slot2.index
			end

			if not slot2 then
				return slot5, {}
			end

			if slot4 == slot31_0 then
				slot7 = nil
				slot8 = true
				slot9 = {}

				for slot13 = slot1 - 1, 1, -1 do
					if slot8 then
						if slot0.grids[slot13].rule == slot31_0 then
							table.insert(slot9, slot13)
						elseif not slot7 then
							slot7 = slot0.grids[slot13].index

							table.insert(slot9, slot13)
						elseif slot7 == slot0.grids[slot13].index then
							table.insert(slot9, slot13)
						else
							slot8 = false
						end
					end
				end

				slot10 = nil
				slot11 = true
				slot12 = {}

				for slot16 = slot1 + 1, #slot0.grids do
					if slot11 then
						if slot0.grids[slot16].rule == slot31_0 then
							table.insert(slot12, slot16)
						elseif not slot10 then
							slot10 = slot0.grids[slot16].index

							table.insert(slot12, slot16)
						elseif slot10 == slot0.grids[slot16].index then
							table.insert(slot12, slot16)
						else
							slot11 = false
						end
					end
				end

				if slot7 == nil and slot10 == nil then
					for slot16 = 1, #slot0.grids do
						table.insert(slot5, slot16)
					end
				elseif slot7 == slot10 then
					for slot16 = 1, #slot9 do
						table.insert(slot5, slot9[slot16])
					end

					table.insert(slot5, slot1)

					for slot16 = 1, #slot12 do
						table.insert(slot5, slot12[slot16])
					end

					slot3 = slot7
				else
					if #slot9 >= #slot12 then
						for slot16 = 1, #slot9 do
							table.insert(slot5, slot9[slot16])
						end

						slot3 = slot7
					else
						for slot16 = 1, #slot12 do
							table.insert(slot5, slot12[slot16])
						end

						slot3 = slot10
					end

					table.insert(slot5, slot1)
				end

				table.insert(slot6, {
					index = slot3,
					count = #slot5
				})
			elseif slot2.rule == slot30_0 then
				slot7, slot8 = nil
				slot9 = slot2.index
				slot10 = nil
				slot11 = true
				slot12 = {}

				for slot16 = slot1 - 1, 1, -1 do
					if slot11 then
						if slot0.grids[slot16].rule == slot31_0 then
							table.insert(slot12, slot16)
						elseif not slot10 then
							slot10 = slot0.grids[slot16].index

							table.insert(slot12, slot16)
						elseif slot10 == slot0.grids[slot16].index then
							table.insert(slot12, slot16)
						else
							slot11 = false
						end
					end
				end

				slot13 = nil
				slot14 = true
				slot15 = {}

				for slot19 = slot1 + 1, #slot0.grids do
					if slot14 then
						if slot0.grids[slot19].rule == slot31_0 then
							table.insert(slot15, slot19)
						elseif not slot13 then
							slot13 = slot0.grids[slot19].index

							table.insert(slot15, slot19)
						elseif slot13 == slot0.grids[slot19].index then
							table.insert(slot15, slot19)
						else
							slot14 = false
						end
					end
				end

				table.insert(slot6, {
					index = slot10,
					count = #slot12 + 1
				})

				slot19 = #slot15 + 1

				table.insert(slot6, {
					index = slot13,
					count = slot19
				})

				for slot19 = 1, #slot12 do
					table.insert(slot5, slot12[slot19])
				end

				for slot19 = 1, #slot15 do
					table.insert(slot5, slot15[slot19])
				end
			else
				for slot10 = slot1 - 1, 1, -1 do
					if slot0:checkGridMatch(slot3, slot0.grids[slot10]) then
						table.insert(slot5, slot10)
					else
						break
					end
				end

				for slot10 = slot1 + 1, #slot0.grids do
					if slot0:checkGridMatch(slot3, slot0.grids[slot10]) then
						table.insert(slot5, slot10)
					else
						break
					end
				end

				table.insert(slot6, {
					index = slot3,
					count = #slot5
				})
			end

			table.sort(slot5, function (slot0, slot1)
				return slot0 < slot1
			end)

			return slot5, slot6
		end,
		checkGridMatch = function (slot0, slot1, slot2)
			if slot1 == slot2.index then
				return true
			elseif slot2.rule == slot31_0 then
				return true
			end

			return false
		end,
		initGrids = function (slot0, slot1)
			slot0:clear()

			for slot5 = 1, slot24_0 do
				table.insert(slot0.grids, slot0:createGridData())
			end

			if slot0:checkGridsMatchAble() then
				slot0:instiateGrids(slot1)
			else
				slot0:initGrids(slot1)
			end

			slot0.comboCheck = false
		end,
		instiateGrids = function (slot0, slot1)
			local slot6, slot7, slot8
			for slot5 = 1, #slot0.grids do
				slot6 = slot0.grids[slot5]

				if not slot6.tf then
					slot7 = tf(instantiate(slot0.tplGrid))

					SetParent(slot7, slot0._content)
					setActive(slot7, true)
					setActive(findTF(slot7, slot6.name), true)

					slot8 = nil
					slot8 = slot1 and (slot24_0 + slot0.gridCreateIndex - 1) * slot26_0.x or (slot0.gridCreateIndex - 1) * slot26_0.x

					if slot6.rule == slot31_0 then
						-- Nothing
					end

					if slot6.rule ~= slot31_0 then
						setActive(findTF(slot7, slot6.name .. "/boom"), slot6.rule == slot30_0)
						setActive(findTF(slot7, slot6.name .. "/thunder"), slot6.rule == slot32_0)
					end

					slot7.anchoredPosition = Vector2(slot8, 0)
					slot0.gridCreateIndex = slot0.gridCreateIndex + 1
					slot6.tf = slot7
				end
			end
		end,
		createGridData = function (slot0)
			local slot1, slot2, slot3, slot4, slot5
			slot1, slot2, slot3, slot4 = nil

			if #slot0.ruleGridList > 0 then
				slot5 = table.remove(slot0.ruleGridList, 1)
				slot1 = slot5.id
				slot4 = slot5.rule
			else
				slot1 = slot34_0[math.random(1, #slot34_0)]
			end

			return {
				moveAble = false,
				eventAble = false,
				speed = slot28_0,
				index = slot33_0[slot1].index,
				name = slot33_0[slot1].name,
				rule = slot4
			}
		end,
		checkGridsMatchAble = function (slot0)
			return true
		end
	}

	slot2:ctor()

	return slot2
end

slot89_0 = false

slot90_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		ctor = function (slot0_2)
			local slot1, slot4, slot5, slot9
			slot0_2._specialTf = slot0_1
			slot0_2._successTf = slot1_1
			slot0_2._effectSuccess = findTF(slot0_2._successTf, "effectSuccess")
			slot0_2._event = slot2_1

			slot4 = function(slot0, slot1, slot2)
				slot0_2:addPowerAmount(slot1.index, slot0_2:getPowerAmount(slot1.series or 0, slot1.combo, slot1.double))
			end

			slot0_2._event:bind(slot14_0, slot4)

			slot0_2.powers = {}

			for slot4 = 1, #slot36_0 do
				slot5 = findTF(slot0_2._specialTf, slot36_0[slot4].name)
				slot9 = findTF(slot0_2._specialTf, slot36_0[slot4].name .. "/text")

				setActive(slot9, slot1_0)
				table.insert(slot0_2.powers, {
					active = false,
					tf = slot5,
					index = slot36_0[slot4].index,
					max = slot36_0[slot4].max,
					cur = slot36_0[slot4].cur,
					text_tf = slot9
				})
			end

			slot0_2._event:bind(slot20_0, function (slot0, slot1, slot2)
				slot0_2.inCameraFlag = true
			end)

			slot1 = slot0_2._event

			slot1:bind(slot21_0, function (slot0, slot1, slot2)
				slot0_2.inCameraFlag = false
				slot0_2.inCameraFadeTime = 200
			end)

			slot0_2.successText = findTF(slot0_2._successTf, "box/text")

			setActive(slot0_2.successText, slot1_0)

			slot0_2.success = {
				cur = 0,
				slider = GetComponent(findTF(slot0_2._successTf, "box"), typeof(Slider)),
				max = slot45_0
			}
		end,
		start = function (slot0)
			for slot4 = 1, #slot0.powers do
				slot5 = slot0.powers[slot4]
				slot5.cur = 0
				slot5.active = false
			end

			slot0.inCameraFlag = false
			slot0.inCameraFadeTime = 0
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
					slot5.cur = slot5.cur - slot42_0 * Time.deltaTime

					if slot5.cur <= 0 then
						slot5.active = false
						slot5.cur = 0
					end
				end

				slot6 = GetComponent(slot5.tf, typeof(Slider))
				slot7 = slot5.cur > 0 and slot5.cur / slot5.max
				slot6.value = slot7 or 0

				setText(slot5.text_tf, math.floor(slot5.cur))
			end

			setText(slot0.successText, math.floor(slot0.success.cur))

			if slot0.success.active and slot0.success.cur > 0 and slot23_0.special_complete and not slot0.inCameraFlag then
				if slot0.inCameraFadeTime > 0 then
					slot0.inCameraFadeTime = slot0.inCameraFadeTime - Time.deltaTime * 1000
				else
					slot0.success.cur = slot0.success.cur - slot43_0 * Time.deltaTime

					if slot0.success.cur <= 0 then
						slot0.success.active = false
						slot0.success.cur = 0

						slot0._event:emit(slot19_0)
					end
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
			slot23_0.special_time = slot0.success.active
			slot23_0.grid_index = 0

			if slot0.waitingSpecial then
				slot0:addPowerAmount(1, 0)
			end
		end,
		clear = function (slot0)
		end,
		updateSpecialData = function (slot0, slot1)
			slot23_0.special_time = slot0.success.active
			slot23_0.grid_index = slot1
			slot23_0.power_grid = 0

			for slot5 = 1, #slot0.powers do
				if slot0.powers[slot5].index == slot1 and slot0.powers[slot5].cur == slot0.powers[slot5].max then
					slot23_0.power_grid = slot0.powers[slot5].index
				end
			end

			slot0._event:emit(slot15_0)
		end,
		resetSpecialData = function (slot0)
			slot23_0.special_complete = false
		end,
		addPowerAmount = function (slot0_2, slot1, slot2)
			local slot3
			slot3 = slot0_2:getPowerByIndex(slot1)

			if slot0_2.success then
				if not slot0_2.success.active then
					slot0_2.success.cur = slot0_2.success.cur + slot2

					if slot0_2.success.max <= slot0_2.success.cur then
						slot0_2.success.cur = slot0_2.success.max

						slot0_2._event:emit(slot18_0, {
							callback = function (slot0)
								if slot0 then
									if not isActive(slot0_2._effectSuccess) then
										setActive(slot0_2._effectSuccess, true)
									end

									slot0_2.success.active = true
									slot23_0.special_complete = false
									slot0_2.waitingSpecial = false
								else
									slot0_2.waitingSpecial = true
								end
							end
						})
					end
				else
					slot0_2.success.cur = slot0_2.success.cur + slot2 / 2

					if slot0_2.success.max <= slot0_2.success.cur then
						slot0_2.success.cur = slot0_2.success.max
					end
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
				slot0_2:updateSpecialData(slot1)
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
		getPowerAmount = function (slot0, slot1, slot2, slot3)
			local slot4, slot5
			if slot1 <= 2 then
				print("分数: " .. slot44_0)

				return slot44_0
			end

			slot4 = slot3 and 2 or 1

			if slot4 == 2 then
				-- Nothing
			end

			slot5 = slot23_0.special_time and slot41_0
			slot5 = slot5 or 1

			print("方块个数: " .. slot1 .. ",combo次数: " .. slot2 .. ", 加倍方块: " .. tostring(slot3) .. "，变身倍率: " .. slot5)
			print("分数: " .. (slot40_0 + (slot1 - slot39_0) * slot38_0) * (1 + slot2 * slot37_0) * slot5)

			return (slot40_0 + (slot1 - slot39_0) * slot38_0) * (1 + slot2 * slot37_0) * slot4 * slot5
		end
	}

	slot3:ctor()

	return slot3
end

slot91_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		ctor = function (slot0_2)
			local slot5
			slot0_2._sceneTf = slot0_1
			slot0_2._event = slot2_1
			slot0_2.bgs = {}
			slot0_2._gameTf = slot1_1
			slot0_2._box = findTF(slot0_2._gameTf, "box")
			slot0_2._specialPower = findTF(slot0_2._gameTf, "specialPower")
			slot0_2._successPower = findTF(slot0_2._gameTf, "successPower")
			slot0_2._top = findTF(slot0_2._gameTf, "top")

			for slot4 = 1, #slot71_0 do
				slot5 = slot71_0[slot4]

				table.insert(slot0_2.bgs, {
					tf = findTF(slot0_2._sceneTf, slot71_0[slot4].source),
					rate = slot71_0[slot4].rate,
					type = slot71_0[slot4].type
				})
			end

			slot0_2._bgBackCanvas = GetComponent(findTF(slot0_2._sceneTf, "scene_background"), typeof(CanvasGroup))
			slot0_2._bgFrontCanvas = GetComponent(findTF(slot0_2._sceneTf, "scene_front"), typeof(CanvasGroup))
			slot0_2._bgBeamCanvas = GetComponent(findTF(slot0_2._sceneTf, "scene/bgBeam"), typeof(CanvasGroup))

			slot0_2._event:bind(slot16_0, function (slot0, slot1, slot2)
				local slot3, slot4, slot5
				slot3 = slot1[1]
				slot4 = slot1[2] and -1 or 1
				slot5 = slot1[3]

				if not slot0_2.inCamera then
					slot0_2:setTargetFllow(Vector2(slot4 * slot3.x / 10, slot4 * slot3.y / 10), slot5)
				end
			end)
			slot0_2._event:bind(slot20_0, function (slot0, slot1, slot2)
				local slot3
				slot0_2.inCamera = true
				slot3 = Vector2(550, 100)

				if slot1 and slot1.playingAction and slot1.playingAction.camera_pos then
					slot3 = slot1.playingAction.camera_pos
				end

				slot0_2:setTargetFllow(slot3)
				slot0_2:setBeam(false)
			end)
			slot0_2._event:bind(slot21_0, function (slot0, slot1, slot2)
				slot0_2.followTf = nil
				slot0_2.followInit = nil

				slot0_2:setTargetFllow(Vector2(0, 0), function ()
				end, true)
				slot0_2:setBeam(true)

				slot0_2.inCamera = false
			end)
		end,
		start = function (slot0)
			local slot5, slot6, slot7
			slot0.targetVec = Vector2(slot56_0.x, slot56_0.y)
			slot0.currentVec = Vector2(slot56_0.x, slot56_0.y)

			for slot4 = 1, #slot0.bgs do
				slot5 = slot0.bgs[slot4].tf
				slot6 = slot0.bgs[slot4].rate
				slot7 = slot0.bgs[slot4].type

				if slot5 then
					setActive(slot5, slot7 == slot67_0 or slot7 == slot70_0)

					slot5.anchoredPosition = Vector2(slot0.currentVec.x * slot6, slot0.currentVec.y * slot6)
				end
			end

			slot0._bgBackCanvas.alpha = 1
			slot0._bgFrontCanvas.alpha = 1
			slot0._bgBeamCanvas.alpha = 0

			setActive(slot0._box, true)
			setActive(slot0._specialPower, true)
			setActive(slot0._successPower, true)
			setActive(slot0._top, true)
		end,
		clear = function (slot0)
			if LeanTween.isTweening(go(slot0._sceneTf)) then
				LeanTween.cancel(go(slot0._sceneTf), false)
			end
		end,
		step = function (slot0)
			local slot1, slot2, slot3, slot4, slot5
			slot1 = {
				0,
				0
			}

			if slot0.followTf then
				slot1 = {
					slot0.followTf.anchoredPosition.x - slot0.followInit.x,
					slot0.followTf.anchoredPosition.y - slot0.followInit.y
				}
			end

			slot2 = 0
			slot3 = 0
			slot4 = slot0.targetVec.x - slot1[1]
			slot5 = slot0.targetVec.y - slot1[2]

			if slot4 ~= slot0.currentVec.x then
				slot2 = (slot4 - slot0.currentVec.x) * slot57_0

				if math.abs(slot2) < slot58_0 then
					slot2 = slot58_0 * math.sign(slot2)
				end

				slot0.currentVec.x = slot0.currentVec.x + slot2

				if math.abs(slot0.currentVec.x - slot4) <= slot58_0 then
					slot0.currentVec.x = slot4
				end
			end

			if slot5 ~= slot0.currentVec.y then
				slot3 = (slot5 - slot0.currentVec.y) * slot57_0

				if math.abs(slot3) < slot58_0 then
					slot3 = slot58_0 * math.sign(slot3)
				end

				slot0.currentVec.y = slot0.currentVec.y + slot3

				if math.abs(slot0.currentVec.y - slot5) <= slot58_0 then
					slot0.currentVec.y = slot5
				end
			end

			if slot2 ~= 0 or slot3 ~= 0 then
				slot0:moveTo(slot0.currentVec)
			end
		end,
		moveTo = function (slot0, slot1)
			local slot6, slot7, slot8
			for slot5 = 1, #slot0.bgs do
				slot6 = slot0.bgs[slot5].tf
				slot7 = slot0.bgs[slot5].rate
				slot8 = slot0.bgs[slot5].type

				if slot8 == slot67_0 or slot8 == slot70_0 then
					slot6.anchoredPosition = Vector2(slot1.x * slot7, slot1.y * slot7)
				end
			end
		end,
		setTargetFllow = function (slot0, slot1, slot2, slot3)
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
		end,
		setBeam = function (slot0_2, slot1_2, slot2_2)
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
	}

	slot3:ctor()

	return slot3
end

slot92_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			slot0_2._scene = slot0_1
			slot0_2._tpl = findTF(slot0_2._scene, "tpl")
			slot0_2._leftRolePos = findTF(slot0_2._scene, "rolePos/leftRole")
			slot0_2._rightRolePos = findTF(slot0_2._scene, "rolePos/rightRole")
			slot0_2._event = slot1_1

			slot0_2._event:bind(slot15_0, function ()
				slot0_2:onGridTrigger()
			end)
			slot0_2._event:bind(slot18_0, function (slot0, slot1, slot2)
				local slot3
				slot3 = false

				for slot7, slot8 in pairs(slot0_2.playingDatas) do
					if slot8.inPlaying then
						slot3 = true
					end
				end

				if slot1.callback then
					slot1.callback(not slot3)
				end

				if not slot3 then
					slot0_2:onRoleSpecial(slot1)
				end
			end)
			slot0_2._event:bind(slot19_0, function ()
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

			slot0.leftRole = slot0:createRole(slot46_0, true, slot0._leftRolePos)
			slot0.rightRole = slot0:createRole(slot47_0, false, slot0._rightRolePos)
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

			slot0._event:emit(slot16_0, {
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
				slot0.skillDeltaTime = slot59_0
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
							slot0:applyOrAddSkillData(slot6)

							break
						end
					end
				end
			end

			slot89_0 = false

			for slot4, slot5 in pairs(slot0.playingDatas) do
				if slot5.inPlaying then
					slot89_0 = true
				end
			end
		end,
		checkEmptySkillTime = function (slot0)
			local slot1, slot2
			if slot0.emptySkillTime and slot0.emptySkillTime <= 0 then
				slot0.emptySkillTime = slot60_0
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
		getRoleTestSkill = function (slot0, slot1)
			return slot1.skill[10]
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
		onRoleSpecial = function (slot0, slot1)
			local slot6
			slot0.leftRole.specialTime = true

			for slot5 = 1, #slot0.leftRole.skill do
				slot6 = slot0.leftRole.skill[slot5]

				if slot6.special_trigger then
					slot0:addRolePlaying(slot0.leftRole, Clone(slot6))
				end
			end
		end,
		onRoleSpecialEnd = function (slot0)
			local slot7
			slot0.leftRole.specialTime = false
			slot1, slot2 = nil

			for slot6 = 1, #slot0.leftRole.skill do
				slot7 = slot0.leftRole.skill[slot6]

				if slot7.special_time and slot7.power_index == 1 and slot7.atk_index > 0 then
					slot2 = Clone(slot7)
				end

				if not slot7.special_trigger and slot7.special_end then
					slot1 = Clone(slot7)
				end
			end

			if slot2 then
				slot0:addRolePlaying(slot0.leftRole, slot2)
			end

			if slot1 then
				slot0:addRolePlaying(slot0.leftRole, slot1)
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
			slot1 = slot23_0.grid_index
			slot2 = slot23_0.power_grid
			slot3 = slot23_0.special_time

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

			if slot4.anim_init_pos then
				findTF(slot6, "body/anim").anchoredPosition = slot4.anim_init_pos
			end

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
			for slot5 = 1, #slot87_0 do
				if slot87_0[slot5].index == slot1 then
					return Clone(slot87_0[slot5])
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
			slot1.animator:Play(slot2, -1, 0)
		end,
		addRolePlaying = function (slot0, slot1, slot2, slot3)
			local slot13, slot14
			for slot7, slot8 in pairs(slot0.playingDatas) do
				if slot7 == slot1.name then
					if slot3 then
						slot0:applyOrAddSkillData(slot8, slot2)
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
		applyOrAddSkillData = function (slot0_2, slot1_2, slot2)
			local slot3, slot4, slot5, slot6
			if slot1_2.inPlaying then
				table.insert(slot1_2.skillDatas, slot2)

				return
			end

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

			if slot3 == slot0_2.leftRole and not slot4.dmg_index then
				slot0_2._leftRolePos:SetSiblingIndex(1)
			elseif slot3 == slot0_2.rightRole and not slot4.dmg_index then
				slot0_2._rightRolePos:SetSiblingIndex(1)
			end

			slot6 = slot4.anim_init_pos

			if slot6 then
				findTF(slot1_2.role.tf, "body/anim").anchoredPosition = slot6
			end

			if slot4.special_end then
				slot1_2.role.specialBody = false
			elseif slot4.special_trigger then
				slot1_2.role.specialBody = true
			end

			slot1_2.actionIndex = 1

			slot0_2:checkAction(slot1_2, function ()
				slot1_2.inPlaying = false

				slot0_2._event:emit(slot16_0, {
					Vector2(0, 0),
					false
				})
			end)
		end,
		checkAction = function (slot0_2, slot1_2, slot2_2)
			local slot3, slot4, slot5, slot12, slot13
			if slot1_2.actions and slot1_2.actionIndex <= #slot1_2.actions then
				local slot5_2, slot6_2, slot7_2, slot8_2, slot9_2, slot10_2
				slot1_2.playingAction = slot1_2.actions[slot1_2.actionIndex]
				slot1_2.actionIndex = slot1_2.actionIndex + 1
				slot3 = slot1_2.playingAction.anim_name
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
					slot0_2._event:emit(slot22_0, true)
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

							slot0_2._event:emit(slot20_0, slot1_2)
						end
					end, function ()
						local slot0, slot1, slot2, slot3, slot4
						if slot9_2 then
							pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot9_2)
						end

						if slot7_2 then
							slot7_2 = false
							slot1_2.role.targetRole.canvasGroup.alpha = 1

							slot0_2._event:emit(slot21_0)
						else
							slot0 = slot1_2.currentSkill.anim_trigger_pos

							if slot0 then
								findTF(slot1_2.role.tf, "body/anim").anchoredPosition = slot0
							end

							slot1 = slot1_2.currentSkill.atk_index

							if slot1 then
								slot2 = slot0_2:getRoleDmgData(slot1_2.role.targetRole, slot1)
								slot3 = slot1_2.role.targetRole.name

								if slot2 then
									for slot7, slot8 in pairs(slot0_2.playingDatas) do
										if slot7 == slot3 then
											slot0_2:applyOrAddSkillData(slot8, Clone(slot2), true)
										end
									end
								end

								slot4 = slot1_2.currentSkill.score

								if slot4 and slot1_2.role == slot0_2.leftRole then
									slot0_2._event:emit(slot17_0, math.random(slot4[1] + slot0_2.addScore[1], slot4[2] + slot0_2.addScore[2]))

									slot0_2.addScore = {
										0,
										0
									}
								end
							end
						end
					end, function ()
						local slot0
						if slot10_2 then
							pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot10_2)
						end

						if LeanTween.isTweening(go(slot1_2.role.tf)) then
							LeanTween.cancel(go(slot1_2.role.tf))
						end

						slot0 = slot1_2.currentSkill.anim_end_pos

						if slot0 then
							findTF(slot1_2.role.tf, "body/anim").anchoredPosition = slot0
						end

						slot0_2._event:emit(slot22_0, false)

						if slot6_2 then
							slot1_2.role.tf.anchoredPosition = Vector2(slot1_2.role.tf.anchoredPosition.x + slot6_2.x, slot1_2.role.tf.anchoredPosition.y + slot6_2.y)
						end

						if slot1_2.currentSkill.special_trigger and slot23_0.special_time and not slot23_0.special_complete then
							slot23_0.special_complete = true
						end

						slot1_2.playingAction = nil

						slot0_2:setDftHandle(slot1_2.role, nil, nil, nil)
						slot0_2:checkAction(slot1_2, slot2_2)
					end)
					slot0_2:playAnimation(slot1_2.role, slot3)
				end

				return
			end

			slot3 = slot1_2.currentSkill.atk_index

			if slot3 == 3 then
				slot4 = slot0_2:getRoleDmgBack(slot1_2.role.targetRole, slot3)
				slot5 = slot1_2.role.targetRole.name

				if slot4 then
					for slot9, slot10 in pairs(slot0_2.playingDatas) do
						if slot9 == slot5 then
							slot0_2:applyOrAddSkillData(slot10, Clone(slot4))
						end
					end
				end
			end

			if slot2_2 then
				slot2_2()
			end
		end,
		moveRole = function (slot0, slot1, slot2)
			local slot3
			if LeanTween.isTweening(go(slot1.tf)) then
				LeanTween.cancel(go(slot1.tf))
			end

			if slot2.distance then
				slot0._event:emit(slot16_0, {
					slot2.distance,
					slot1 == slot0.leftRole
				})
				LeanTween.move(slot1.tf, Vector3(slot2.distance.x, slot2.distance.y, 0), slot2.time):setEase(slot2.ease or LeanTweenType.linear)
			elseif slot2.distance_m then
				slot3 = Vector2(slot1.tf.anchoredPosition.x + slot2.distance_m.x, slot1.tf.anchoredPosition.y + slot2.distance_m.y)

				slot0._event:emit(slot16_0, {
					slot3,
					slot1 == slot0.leftRole
				})
				LeanTween.move(slot1.tf, Vector3(slot3.x, slot3.y, 0), slot2.time):setEase(slot2.ease or LeanTweenType.linear)
			end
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
		end,
		getRoleDmgBack = function (slot0, slot1, slot2)
			local slot3, slot8
			slot3 = slot1.skill

			for slot7 = 1, #slot3 do
				slot8 = slot3[slot7]

				if slot8.dmg_back and slot8.special_time == tobool(slot1.specialBody) then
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
	return "GridGameReUI"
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
	slot0_1:bind(slot17_0, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1)
	end)
	slot0_1:bind(slot22_0, function (slot0, slot1, slot2)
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
	local slot1, slot3, slot4, slot5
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

	for slot4 = 1, #slot50_0 do
		local slot6_1
		slot5 = findTF(slot0_1.selectedUI, "ad/leftRole/role" .. slot50_0[slot4])

		setActive(slot5, true)

		slot6_1 = slot50_0[slot4]

		onButton(slot0_1, slot5, function ()
			slot46_0, slot47_0 = slot0_1:checkRoleId(slot6_1, slot47_0, slot51_0)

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

	for slot4 = 1, #slot51_0 do
		local slot6_1_1
		slot5 = findTF(slot0_1.selectedUI, "ad/rightRole/role" .. slot51_0[slot4])

		setActive(slot5, true)

		slot6_1_1 = slot51_0[slot4]

		onButton(slot0_1, slot5, function ()
			slot47_0, slot46_0 = slot0_1:checkRoleId(slot6_1_1, slot46_0, slot50_0)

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

	slot0_1.btnDay = findTF(slot0_1.selectedUI, "ad/btnDay")
	slot0_1.btnNight = findTF(slot0_1.selectedUI, "ad/btnNight")
	slot1 = slot0_1:getGameUsedTimes()
	slot1 = slot1 or 0
	slot70_0 = slot53_0[slot1 + 1] and slot53_0[slot1 + 1] or slot69_0

	setActive(findTF(slot0_1.btnDay, "on"), slot70_0 == slot68_0)
	setActive(findTF(slot0_1.btnNight, "on"), slot70_0 == slot69_0)
	onButton(slot0_1, slot0_1.btnDay, function ()
		slot70_0 = slot68_0

		setActive(findTF(slot0_1.btnDay, "on"), true)
		setActive(findTF(slot0_1.btnNight, "on"), false)
		slot0_1:updateMenuUI()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnNight, function ()
		slot70_0 = slot69_0

		setActive(findTF(slot0_1.btnDay, "on"), false)
		setActive(findTF(slot0_1.btnNight, "on"), true)
		slot0_1:updateMenuUI()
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

		if slot55_0 <= slot0 and slot0_1.selectedUI then
			slot0_1:updateSelectedUI()
			setActive(slot0_1.selectedUI, true)
		else
			slot2 = nil
			slot2 = slot0 == 0 and 1 or slot1 > 0 and slot0 + 1 or slot0
			slot70_0 = slot53_0[slot0 + 1] and slot53_0[slot0 + 1] or 1

			if slot2 > #slot52_0 then
				slot2 = #slot52_0
			end

			slot3 = slot52_0[slot2]
			slot46_0 = slot3[1]
			slot47_0 = slot3[2]

			setActive(slot0_1.menuUI, false)
			slot0_1:readyStart()
		end
	end, SFX_CONFIRM)

	slot3 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}

	for slot7 = 1, 7 do
		local slot8_1
		slot8_1 = tf(instantiate(slot3))
		slot8_1.name = "battleItem_" .. slot7

		setParent(slot8_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))
		GetSpriteFromAtlasAsync(slot6_0, "battleDesc" .. slot7, function (slot0)
			setImageSprite(findTF(slot8_1, "state_open/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot8_1, "state_clear/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot8_1, "state_current/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot8_1, "state_closed/buttomDesc"), slot0, true)
		end)
		setActive(slot8_1, true)
		table.insert(slot0_1.battleItems, slot8_1)
	end

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.checkRoleId = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = slot2

	if not slot0:matchRoleId(slot1, slot2) then
		for slot9 = 1, #slot3 do
			slot5 = slot3[slot9]

			if slot0:matchRoleId(slot1, slot5) then
				return slot1, slot5
			end
		end
	end

	return slot1, slot2
end

slot0_0.matchRoleId = function(slot0, slot1, slot2)
	local slot7
	if slot1 == slot2 then
		return false
	end

	for slot6 = 1, #slot49_0 do
		slot7 = slot49_0[slot6]

		if table.contains(slot7, slot1) and table.contains(slot7, slot2) then
			return false
		end
	end

	return true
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
	slot0.boxController = slot88_0(findTF(slot0.gameUI, "box"), slot0)
	slot0.specialController = slot90_0(findTF(slot0.gameUI, "specialPower"), findTF(slot0.gameUI, "successPower"), slot0)
	slot0.bgController = slot91_0(findTF(slot0._tf, "sceneContainer"), slot0.gameUI, slot0)
	slot0.roleController = slot92_0(findTF(slot0._tf, "sceneContainer/scene"), slot0)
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

		if slot46_0 == slot5.id then
			setActive(findTF(slot5.tf, "selected"), true)
			setActive(findTF(slot5.tf, "unSelected"), false)
		else
			setActive(findTF(slot5.tf, "selected"), false)
			setActive(findTF(slot5.tf, "unSelected"), true)
		end
	end

	for slot4 = 1, #slot0.rightSelectRole do
		slot5 = slot0.rightSelectRole[slot4]

		setGray(slot5.tf, not slot0:matchRoleId(slot46_0, slot5.id), true)

		if slot47_0 == slot5.id then
			setActive(findTF(slot5.tf, "selected"), true)
			setActive(findTF(slot5.tf, "unSelected"), false)
		else
			setActive(findTF(slot5.tf, "selected"), false)
			setActive(findTF(slot5.tf, "unSelected"), true)
		end
	end
end

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4, slot5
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

	slot5 = nil

	if slot70_0 == slot68_0 then
		slot5 = slot65_0
	elseif slot70_0 == slot69_0 then
		slot5 = slot66_0
	end

	for slot9, slot10 in ipairs(slot64_0) do
		setActive(findTF(slot0._tf, "bg/" .. slot10), table.contains(slot5, slot10))
	end

	setActive(findTF(slot0.menuUI, "bg/title_day"), slot70_0 == slot68_0)
	setActive(findTF(slot0.menuUI, "bg/title_night"), slot70_0 ~= slot68_0)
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
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)

	if slot2_0 and slot0.bgm ~= slot2_0 then
		slot0.bgm = slot2_0

		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2_0)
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
	slot0.gameTime = slot7_0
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
