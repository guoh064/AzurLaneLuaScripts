local slot14, slot24, slot25, slot26, slot27, slot28, slot29, slot30, slot31, slot33, slot34, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot46_0, slot47_0, slot48_0, slot49_0, slot50_0, slot51_0, slot52_0, slot53_0, slot54_0, slot55_0, slot56_0, slot57_0, slot58_0, slot59_0
slot0_0 = class("CatchTreasureGameView", import("..BaseMiniGameView"))
slot1_0 = "story-richang-5"
slot2_0 = "event:/ui/ddldaoshu2"
slot3_0 = "event:/ui/taosheng"
slot4_0 = "event:/ui/zhuahuo"
slot5_0 = "event:/ui/deshou"
slot6_0 = "event:/ui/shibai"
slot7_0 = 60
slot8_0 = "ui/minigameui/catchtreasuregameui_atlas"
slot9_0 = "salvage_tips"
slot10_0 = "event item done"
slot11_0 = "boat state stand"
slot12_0 = "boat state thorw"
slot13_0 = "boat state wait"
slot14 = "item act static"
slot15_0 = "item act dynamic"
slot16_0 = "item catch normal"
slot17_0 = "item catch release"
slot18_0 = "item catch unable"
slot19_0 = "item good happy"
slot20_0 = "item good surprise"
slot21_0 = "item good release"
slot22_0 = "item good none"
slot23_0 = "item scene back"
slot24 = "item scene middle"
slot25 = "item scene front"
slot26 = "item type fish"
slot27 = "item type submarine"
slot28 = "item type goods"
slot29 = "item type sundries"
slot30 = "item type time"
slot31 = "item type back"
slot33 = "item type name "
slot34 = {
	{
		type = slot14,
		range = {
			5,
			8
		}
	},
	{
		type = slot15_0,
		range = {
			5,
			8
		}
	}
}
slot35_0 = {
	{
		{
			repeated = true,
			type = slot31,
			amount = {
				8,
				10
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				6,
				6
			},
			name = {
				"treasure",
				"gold"
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				2,
				2
			},
			name = {
				"rock"
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				4,
				4
			},
			name = {
				"shell"
			}
		},
		{
			repeated = true,
			type = slot29,
			amount = {
				3,
				3
			}
		},
		{
			repeated = true,
			type = slot30,
			amount = {
				2,
				2
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				2,
				2
			},
			name = {
				"fish_1",
				"fish_2",
				"fish_3",
				"fish_4"
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				1,
				1
			},
			name = {
				"turtle"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				1,
				1
			},
			name = {
				"submarine_1"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				0,
				0
			},
			name = {
				"submarine_2"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				0,
				0
			},
			name = {
				"submarine_3"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				1,
				1
			},
			name = {
				"submarine_4"
			}
		}
	},
	{
		{
			repeated = true,
			type = slot31,
			amount = {
				8,
				10
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				2,
				2
			},
			name = {
				"treasure",
				"gold",
				"shell"
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				0,
				0
			},
			name = {
				"rock"
			}
		},
		{
			repeated = true,
			type = slot29,
			amount = {
				0,
				0
			}
		},
		{
			repeated = true,
			type = slot30,
			amount = {
				2,
				2
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				2,
				2
			},
			name = {
				"fish_1",
				"fish_4"
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				3,
				3
			},
			name = {
				"fish_2"
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				6,
				6
			},
			name = {
				"fish_3"
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				5,
				5
			},
			name = {
				"turtle"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				0,
				0
			},
			name = {
				"submarine_1"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				1,
				1
			},
			name = {
				"submarine_2"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				1,
				1
			},
			name = {
				"submarine_3"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				0,
				0
			},
			name = {
				"submarine_4"
			}
		}
	},
	{
		{
			repeated = true,
			type = slot31,
			amount = {
				8,
				10
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				2,
				2
			},
			name = {
				"treasure"
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				1,
				1
			},
			name = {
				"rock"
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				2,
				2
			},
			name = {
				"gold"
			}
		},
		{
			repeated = true,
			type = slot28,
			amount = {
				2,
				2
			},
			name = {
				"shell"
			}
		},
		{
			repeated = true,
			type = slot29,
			amount = {
				1,
				1
			}
		},
		{
			repeated = true,
			type = slot30,
			amount = {
				2,
				2
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				2,
				2
			},
			name = {
				"fish_1",
				"fish_4"
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				2,
				2
			},
			name = {
				"fish_2"
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				3,
				3
			},
			name = {
				"fish_3"
			}
		},
		{
			repeated = true,
			type = slot26,
			amount = {
				2,
				2
			},
			name = {
				"turtle"
			}
		},
		{
			repeated = false,
			type = slot27,
			amount = {
				3,
				3
			},
			name = {
				"submarine_1",
				"submarine_2",
				"submarine_3",
				"submarine_4"
			}
		}
	}
}
slot36_0 = {
	{
		score = 200,
		name = "fish_1",
		catch_speed = 130,
		speed = 150,
		release_speed = 200,
		type = slot26,
		act = slot15_0,
		catch = slot17_0,
		create_range = {
			0,
			9999,
			130,
			260
		},
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0
	},
	{
		score = 250,
		name = "fish_2",
		catch_speed = 75,
		speed = 100,
		leave_direct = -1,
		release_speed = 200,
		type = slot26,
		act = slot15_0,
		catch = slot17_0,
		create_range = {
			0,
			9999,
			130,
			260
		},
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot20_0
	},
	{
		score = 400,
		name = "fish_3",
		catch_speed = 220,
		speed = 350,
		release_speed = 300,
		type = slot26,
		act = slot15_0,
		catch = slot17_0,
		create_range = {
			0,
			9999,
			130,
			260
		},
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0
	},
	{
		score = 150,
		name = "fish_4",
		catch_speed = 160,
		speed = 120,
		release_speed = 200,
		type = slot26,
		act = slot15_0,
		catch = slot17_0,
		create_range = {
			0,
			9999,
			130,
			260
		},
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0
	},
	{
		score = 180,
		name = "turtle",
		catch_speed = 100,
		speed = 80,
		release_speed = 100,
		type = slot26,
		act = slot15_0,
		catch = slot17_0,
		create_range = {
			0,
			9999,
			130,
			260
		},
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0
	},
	{
		score = -150,
		name = "submarine_1",
		speed = 200,
		catch_speed = 100,
		release_speed = 200,
		type = slot27,
		act = slot15_0,
		catch = slot17_0,
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0,
		interaction = {
			time = {
				3,
				7
			},
			parame = {
				"swim"
			}
		}
	},
	{
		score = -100,
		name = "submarine_2",
		speed = 150,
		catch_speed = 100,
		release_speed = 200,
		type = slot27,
		act = slot15_0,
		catch = slot17_0,
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0,
		interaction = {
			time = {
				3,
				7
			},
			parame = {
				"swim"
			}
		}
	},
	{
		score = -80,
		name = "submarine_3",
		speed = 120,
		catch_speed = 100,
		release_speed = 200,
		type = slot27,
		act = slot15_0,
		catch = slot17_0,
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0,
		interaction = {
			time = {
				3,
				7
			},
			parame = {
				"swim"
			}
		}
	},
	{
		score = -50,
		name = "submarine_4",
		speed = 90,
		catch_speed = 100,
		release_speed = 200,
		type = slot27,
		act = slot15_0,
		catch = slot17_0,
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot21_0,
		interaction = {
			time = {
				3,
				7
			},
			parame = {
				"swim"
			}
		}
	},
	{
		score = -50,
		name = "boom",
		speed = 500,
		catch_speed = 300,
		type = slot29,
		act = slot15_0,
		catch = slot16_0,
		move_range = {
			-300,
			1800,
			0,
			0
		},
		good = slot20_0
	},
	{
		speed = 0,
		name = "rock",
		score = 50,
		catch_speed = 80,
		type = slot28,
		act = slot14,
		catch = slot16_0,
		good = slot22_0
	},
	{
		score = 300,
		name = "gold",
		speed = 0,
		catch_speed = 160,
		type = slot28,
		act = slot14,
		catch = slot16_0,
		create_range = {
			0,
			9999,
			0,
			130
		},
		good = slot19_0
	},
	{
		score = 600,
		name = "treasure",
		speed = 0,
		catch_speed = 55,
		type = slot28,
		act = slot14,
		catch = slot16_0,
		create_range = {
			0,
			9999,
			0,
			130
		},
		good = slot19_0
	},
	{
		score = 600,
		name = "watch",
		time = 20,
		catch_speed = 180,
		speed = 0,
		type = slot30,
		act = slot14,
		catch = slot16_0,
		create_range = {
			0,
			9999,
			0,
			130
		},
		good = slot19_0
	},
	{
		score = 200,
		name = "shell",
		speed = 0,
		catch_speed = 100,
		type = slot28,
		act = slot14,
		catch = slot16_0,
		create_range = {
			0,
			9999,
			0,
			130
		},
		good = slot19_0,
		catch_rule = {
			targetName = "pearl",
			state = {
				1
			}
		},
		anim_data = {
			state_change = {
				1,
				2
			},
			time = {
				3,
				5
			}
		}
	},
	{
		speed = 0,
		name = "pearl",
		score = 500,
		catch_speed = 200,
		type = "item type bind",
		act = slot14,
		catch = slot16_0,
		good = slot19_0
	},
	{
		name = "Anglerfish",
		direct = -1,
		speed = 30,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Fish_A",
		direct = -1,
		speed = 20,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Fish_B",
		direct = -1,
		speed = 20,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Fish_C",
		direct = -1,
		speed = 20,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Fish_D",
		direct = -1,
		speed = 10,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Fish_E",
		direct = -1,
		speed = 30,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Fish_manjuu",
		direct = -1,
		speed = 20,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Seal",
		direct = -1,
		speed = 30,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Submarine",
		direct = -1,
		speed = 30,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	},
	{
		name = "Sunfish",
		direct = -1,
		speed = 30,
		type = slot31,
		act = slot15_0,
		scene = slot23_0,
		catch = slot18_0,
		create_range = {
			-9999,
			9999,
			130,
			600
		},
		move_range = {
			-400,
			1800,
			0,
			0
		}
	}
}
slot37_0 = 500
slot38_0 = 300
slot39_0 = 200
slot40_0 = 200
slot41_0 = 45
slot42_0 = 2.5
slot43_0 = 50
slot44_0 = 100
slot45_0 = 580
slot46_0 = 130
slot47_0 = {
	{
		color = "8dff1e",
		font = 44,
		score = 500
	},
	{
		color = "d0fb09",
		font = 44,
		score = 400
	},
	{
		color = "ffec1e",
		font = 44,
		score = 300
	},
	{
		score = 200,
		color = "fcdc2a"
	},
	{
		score = 100,
		color = "f1b524"
	},
	{
		score = 0,
		color = "ffa024"
	},
	{
		score = -100,
		color = "680c00"
	},
	{
		score = -200,
		color = "6f1807"
	}
}
slot48_0 = "char apply position"
slot49_0 = "char apply move"
slot50_0 = "char apply act"
slot51_0 = {
	{
		speed = 3,
		tf = "Shiratsuyu",
		id = 1,
		bindIds = {
			2
		},
		actions = {
			{
				posX = -1200,
				type = slot48_0
			},
			{
				trigger = "moveA",
				type = slot50_0
			},
			{
				sync = true,
				direct = -1,
				offsetX = -50,
				type = slot49_0,
				moveToX = {
					300,
					400
				}
			},
			{
				time = 2,
				trigger = "actA",
				type = slot50_0
			},
			{
				time = 2,
				trigger = "actB",
				type = slot50_0
			},
			{
				time = 0,
				trigger = "moveB",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					2000,
					2000
				}
			}
		}
	},
	{
		id = 2,
		tf = "Shigure",
		speed = 3,
		actions = {
			{
				posX = 1200,
				type = slot48_0
			},
			{
				trigger = "moveA",
				type = slot50_0
			},
			{
				sync = true,
				direct = -1,
				offsetX = 50,
				type = slot49_0
			},
			{
				time = 2,
				trigger = "actA",
				type = slot50_0
			},
			{
				time = 2,
				trigger = "actB",
				type = slot50_0
			},
			{
				time = 0,
				trigger = "moveB",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					2100,
					2200
				}
			}
		}
	},
	{
		id = 3,
		tf = "eldridge",
		speed = 2,
		actions = {
			{
				posX = -1200,
				type = slot48_0
			},
			{
				trigger = "move",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					100,
					300
				}
			},
			{
				trigger = "act",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					600,
					700
				}
			},
			{
				trigger = "act",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					1300,
					1300
				}
			}
		}
	},
	{
		id = 4,
		tf = "bombBoat",
		speed = 4,
		actions = {
			{
				posX = 1200,
				type = slot48_0
			},
			{
				trigger = "move",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					-1100,
					-1300
				}
			}
		}
	},
	{
		id = 5,
		tf = "Fleet",
		speed = 3,
		actions = {
			{
				posX = -1200,
				type = slot48_0
			},
			{
				trigger = "move",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					500,
					700
				}
			},
			{
				time = 4,
				trigger = "act",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					1300,
					1500
				}
			}
		}
	},
	{
		id = 6,
		tf = "Glowworm",
		speed = 4,
		actions = {
			{
				posX = 1200,
				type = slot48_0
			},
			{
				trigger = "move",
				type = slot50_0
			},
			{
				direct = -1,
				type = slot49_0,
				moveToX = {
					-550,
					-1000
				}
			},
			{
				time = 2,
				trigger = "act",
				type = slot50_0
			}
		}
	}
}
slot52_0 = {
	25,
	30
}
slot53_0 = {
	1,
	3,
	4,
	5,
	6
}
slot54_0 = {
	"actA",
	"actB"
}
slot55_0 = {
	10,
	15
}

slot56_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			slot0_2._sceneTf = slot0_1
			slot0_2._boatTf = findTF(slot0_1, "boat")
			slot0_2._event = slot1_1
			slot0_2._hookTf = findTF(slot0_2._boatTf, "body/hook")
			slot0_2._hookContent = findTF(slot0_2._hookTf, "container/content")
			slot0_2._hookCollider = findTF(slot0_2._hookTf, "container/collider")
			slot0_2._sceneContent = findTF(slot0_2._sceneTf, "container/content")
			slot0_2.hookAnimator = GetComponent(findTF(slot0_2._hookTf, "bottom"), typeof(Animator))
			slot0_2.hookMaskAnimator = GetComponent(findTF(slot0_2._hookTf, "mask/img"), typeof(Animator))
			slot0_2.captainAnimator = GetComponent(findTF(slot0_2._boatTf, "body/captain/img"), typeof(Animator))

			GetComponent(findTF(slot0_2._boatTf, "body/captain/img"), typeof(DftAniEvent)):SetEndEvent(function ()
				if slot0_2.inGoodAct then
					slot0_2.inGoodAct = false
				end
			end)

			slot0_2.marinerAnimator = GetComponent(findTF(slot0_2._boatTf, "body/mariner/img"), typeof(Animator))
		end,
		start = function (slot0)
			slot0._hookTf.sizeDelta = Vector2(0, 1)
			slot0.boatState = slot11_0
			slot0.hookRotation = slot41_0
			slot0.hookRotationSpeed = 0
			slot0.hookTargetRotation = slot41_0
			slot0.throwHook = false
			slot0.inGoodAct = false

			if slot0.catchItem then
				destroy(slot0.catchItem.tf)

				slot0.catchItem = nil
			end

			slot0.marinerActTime = nil
			slot0.marinerActName = nil

			slot0:leaveItem()
		end,
		step = function (slot0)
			local slot1, slot3
			if slot0.boatState == slot11_0 then
				slot0:checkChangeRotation()

				slot0.hookRotation = slot0.hookRotation + slot0:getSpringRotation()
				slot0._hookTf.localEulerAngles = Vector3(0, 0, slot0.hookRotation)
			elseif slot0.boatState == slot12_0 then
				if slot0.throwHook then
					slot0._hookTf.sizeDelta = Vector2(0, slot0._hookTf.sizeDelta.y + slot39_0 * Time.deltaTime)

					if slot38_0 < slot0._hookTf.sizeDelta.y * math.cos(math.deg2Rad * math.abs(slot0.hookRotation)) or slot37_0 < slot0._hookTf.sizeDelta.y then
						slot0.throwHook = false
					end
				else
					slot1 = slot0:hookBack()

					if not slot0.catchItem and slot1 then
						slot0.boatState = slot11_0
					elseif slot0.catchItem then
						slot3 = slot0._sceneContent:InverseTransformPoint(slot0._hookContent.position)

						if (slot0.catchItem.data.catch == slot17_0 or slot0.catchItem.data.act == slot15_0) and slot45_0 < slot3.y then
							slot0.boatState = slot13_0

							slot0:leaveItem()
						elseif slot1 then
							slot0.boatState = slot13_0

							slot0:leaveItem()
						end
					end
				end
			elseif slot0.boatState == slot13_0 then
				if not slot0:hookBack() then
					return
				end

				if slot0.inGoodAct then
					return
				end

				slot0.boatState = slot11_0
			end

			if slot0.boatState == slot12_0 and slot0.throwHook then
				slot0.hookAnimator:SetBool("hook", true)
				slot0.hookMaskAnimator:SetBool("hook", true)
			else
				slot0.hookAnimator:SetBool("hook", false)
				slot0.hookMaskAnimator:SetBool("hook", false)
			end

			if slot0.boatState == slot12_0 then
				if slot0.throwHook then
					slot0.captainAnimator:SetInteger("state", 4)
				else
					slot1 = 1

					if slot0.catchItem then
						slot1 = slot0.catchItem.data.catch_speed >= 100 and 1 or slot0.catchItem.data.catch_speed >= 50 and slot0.catchItem.data.catch_speed <= 100 and 2 or 3
					end

					slot0.captainAnimator:SetInteger("state", slot1)
				end
			else
				slot0.captainAnimator:SetInteger("state", 0)
			end

			if not slot0.marinerActTime then
				slot0.marinerActTime = math.random(slot55_0[1], slot55_0[2])
				slot0.marinerActName = slot54_0[math.random(1, #slot54_0)]
			elseif slot0.marinerActTime <= 0 then
				slot0.marinerAnimator:SetTrigger(slot0.marinerActName)

				slot0.marinerActTime = math.random(slot55_0[1], slot55_0[2])
				slot0.marinerActName = slot54_0[math.random(1, #slot54_0)]
			else
				slot0.marinerActTime = slot0.marinerActTime - Time.deltaTime
			end
		end,
		hookBack = function (slot0)
			local slot1
			if slot0._hookTf.sizeDelta.y > 1 then
				slot1 = slot40_0 * Time.deltaTime

				if slot0.catchItem then
					slot1 = slot0.catchItem.data.catch_speed * Time.deltaTime
				end

				slot0._hookTf.sizeDelta = Vector2(0, slot0._hookTf.sizeDelta.y - slot1)

				return false
			elseif slot0._hookTf.sizeDelta.y < 1 then
				slot0._hookTf.sizeDelta = Vector2(0, 1)

				return false
			end

			return true
		end,
		leaveItem = function (slot0)
			if slot0.catchItem then
				slot0._event:emit(slot10_0, slot0.catchItem, function ()
				end)

				slot0.inGoodAct = true

				if slot0.catchItem.data.good == slot19_0 then
					slot0.captainAnimator:SetTrigger("happy")
					slot0.marinerAnimator:SetTrigger("happy")
				elseif slot0.catchItem.data.good == slot21_0 then
					slot0.captainAnimator:SetTrigger("release")
				elseif slot0.catchItem.data.good == slot20_0 then
					slot0.captainAnimator:SetTrigger("surprise")
					slot0.marinerAnimator:SetTrigger("surprise")
				elseif slot0.catchItem.data.good == slot22_0 then
					slot0.inGoodAct = false
				end

				slot0.catchItem = nil
			end
		end,
		throw = function (slot0)
			if slot0.boatState ~= slot11_0 then
				return
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)

			slot0.throwHook = true
			slot0.boatState = slot12_0
		end,
		setCatchItem = function (slot0, slot1)
			if slot0.boatState == slot12_0 and slot0.throwHook then
				slot0.catchItem = slot1
				slot0.throwHook = false
				slot1.tf.localScale = Vector3(math.sign(slot1.tf.localScale.x), 1, 1)

				SetParent(slot1.tf, slot0._hookContent)

				slot1.tf.anchoredPosition = Vector2(0, 0)

				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_0)
			end
		end,
		getSpringRotation = function (slot0)
			slot0.hookRotationSpeed = slot0.hookRotationSpeed + math.sign(slot0.hookTargetRotation) * slot42_0

			if slot43_0 < math.abs(slot0.hookRotationSpeed) then
				slot0.hookRotationSpeed = slot43_0 * math.sign(slot0.hookTargetRotation)
			end

			return slot0.hookRotationSpeed * Time.deltaTime
		end,
		checkChangeRotation = function (slot0)
			if slot0.hookTargetRotation > 0 and slot0.hookTargetRotation < slot0.hookRotation then
				slot0.hookTargetRotation = -slot0.hookTargetRotation
			elseif slot0.hookTargetRotation < 0 and slot0.hookRotation < slot0.hookTargetRotation then
				slot0.hookTargetRotation = -slot0.hookTargetRotation
			end
		end,
		inCatch = function (slot0)
			return slot0.boatState == slot12_0 and slot0.throwHook
		end,
		getHookPosition = function (slot0)
			return slot0._hookCollider.position
		end,
		gameOver = function (slot0)
			slot0.captainAnimator:SetTrigger("end")
			slot0.marinerAnimator:SetTrigger("end")
		end,
		destroy = function (slot0)
		end
	}

	slot2:ctor()

	return slot2
end

slot57_0 = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = {
		ctor = function (slot0)
			local slot1
			slot0._event = slot3_1
			slot0._sceneTpls = findTF(slot0_1, "sceneTpls")
			slot0._backSceneTpls = findTF(slot1_1, "bgTpls")
			slot0._gameMission = slot2_1 + 1
			slot1 = findTF(slot0_1, "container")
			slot0._createBounds = {
				slot1.sizeDelta.x,
				slot1.sizeDelta.y
			}
			slot0._parentTf = findTF(slot1, "content")
			slot0._backParentTf = findTF(slot1_1, "container/content")
			slot0.items = {}
		end,
		getParentInversePos = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot1.tf.position
			slot3 = nil

			return (not slot1.data.scene or (slot1.data.scene ~= slot23_0 or slot0._backParentTf:InverseTransformPoint(slot2)) and slot0._parentTf:InverseTransformPoint(slot2)) and slot0._parentTf:InverseTransformPoint(slot2)
		end,
		addItemDone = function (slot0_2, slot1_2, slot2)
			local slot3, slot4
			slot3 = slot0_2:getParentInversePos(slot1_2)

			if slot1_2.data.act == slot15_0 or slot1_2.data.catch == slot17_0 then
				slot3.y = slot45_0
			end

			slot1_2.tf.anchoredPosition = slot3

			slot0_2:addItemParent(slot1_2)

			slot1_2.tf.localScale = Vector3(2.5 * math.sign(slot1_2.tf.localScale.x), 2.5, 2.5)
			slot1_2.tf.localEulerAngles = Vector3(0, 0, 0)
			slot1_2.catchAble = false
			slot1_2.targetRemove = true

			if slot1_2.data.catch == slot16_0 then
				GetComponent(slot1_2.tf, typeof(DftAniEvent)):SetEndEvent(function ()
					slot0_2:destroyItem(slot1_2)
				end)
				GetComponent(slot1_2.tf, typeof(Animator)):SetTrigger("catch")
			elseif slot1_2.data.catch == slot17_0 then
				slot4 = slot1_2.data.leave_direct
				slot4 = slot4 or 1
				slot1_2.direct = slot4
				slot1_2.targetX = slot4 * math.sign(slot1_2.tf.localScale.x) == -1 and slot1_2.data.move_range[2] or slot1_2.data.move_range[1]

				GetComponent(slot1_2.tf, typeof(DftAniEvent)):SetEndEvent(function ()
					slot1_2.moveAble = true
				end)

				slot1_2.moveAble = false

				GetComponent(slot1_2.tf, typeof(Animator)):SetTrigger("release")
				table.insert(slot0_2.items, slot1_2)
			end
		end,
		start = function (slot0)
			slot0:clearItems()
			slot0:prepareItems()
			slot0:setItemPosition()
		end,
		clearItems = function (slot0)
			for slot4 = #slot0.items, 1, -1 do
				slot0:destroyItem(table.remove(slot0.items, slot4))

				slot5 = nil
			end

			slot0.items = {}
		end,
		prepareItems = function (slot0)
			local slot7, slot9, slot11, slot16
			for slot5, slot6 in pairs(slot35_0[math.random(1, #slot35_0)]) do
				slot7 = math.random(slot6.amount[1], slot6.amount[2])
				slot9 = slot6.repeated
				slot11 = slot0:getItemsByType(slot6.type, slot6.name)

				for slot15 = 1, slot7 do
					slot16 = nil

					if slot9 then
						slot16 = slot11[math.random(1, #slot11)]
					elseif #slot11 > 0 then
						slot16 = table.remove(slot11, math.random(1, #slot11))
					end

					if slot16 then
						table.insert(slot0.items, slot0:createItem(slot16))
					end
				end
			end
		end,
		getItemsByType = function (slot0, slot1, slot2)
			local slot3
			slot3 = {}

			for slot7 = 1, #slot36_0 do
				if slot36_0[slot7].type == slot1 then
					if slot2 then
						if table.contains(slot2, slot36_0[slot7].name) then
							table.insert(slot3, slot36_0[slot7])
						end
					else
						table.insert(slot3, slot36_0[slot7])
					end
				end
			end

			return slot3
		end,
		getItemDataByName = function (slot0, slot1)
			for slot5 = 1, #slot36_0 do
				if slot36_0[slot5].name == slot1 then
					return slot36_0[slot5]
				end
			end

			return nil
		end,
		createItem = function (slot0, slot1)
			local slot2
			slot2 = {
				data = slot1,
				tf = nil,
				targetX = nil,
				targetY = nil,
				direct = slot1.direct or 1,
				moveAble = true,
				catchAble = true,
				targetRemove = false,
				interaction = slot1.interaction and true or false,
				interactionName = nil,
				interactionTime = nil,
				animStateIndex = nil,
				nextAnimTime = nil
			}

			slot0:instantiateItem(slot2)

			return slot2
		end,
		instantiateItem = function (slot0, slot1)
			local slot2
			slot2 = nil
			slot1.tf = tf(Instantiate((slot1.data.scene ~= slot23_0 or findTF(slot0._backSceneTpls, slot1.data.name)) and findTF(slot0._sceneTpls, slot1.data.name)))

			setActive(slot1.tf, true)
			slot0:addItemParent(slot1)
		end,
		addItemParent = function (slot0, slot1)
			if slot1.data.scene then
				if slot1.data.scene == slot23_0 then
					SetParent(slot1.tf, slot0._backParentTf)
				else
					SetParent(slot1.tf, slot0._parentTf)
				end
			else
				SetParent(slot1.tf, slot0._parentTf)
			end
		end,
		setItemPosition = function (slot0)
			local slot4, slot9, slot3_2
			if not slot0.items or #slot0.items == 0 then
				return
			end

			slot3_2 = slot0:mixSplitePos(slot0:splitePositions(0, slot0._createBounds[1]), slot0:splitePositions(0, slot0._createBounds[2]))

			slot4 = function(slot0)
				local slot1, slot6, slot7, slot9, slot10, slot11, slot13, slot14, slot15
				if slot0 then
					slot1 = {}

					for slot5 = 1, #slot3_2 do
						slot6 = slot5
						slot7 = slot3_2[slot5]
						slot9 = slot0[2]
						slot10 = slot0[3]
						slot11 = slot0[4]
						slot13 = slot7[1][2]
						slot14 = slot7[2][1]
						slot15 = slot7[2][2]

						if slot0[1] <= slot7[1][1] and slot13 <= slot9 and slot10 <= slot14 and slot15 <= slot11 then
							table.insert(slot1, slot6)
						end
					end

					if #slot1 > 0 then
						return table.remove(slot3_2, slot1[math.random(1, #slot1)])
					end
				end

				if #slot3_2 > 0 then
					return table.remove(slot3_2, math.random(1, #slot3_2))
				else
					return {
						{
							0,
							1300
						},
						{
							100,
							300
						}
					}
				end
			end

			for slot8 = 1, #slot0.items do
				slot9 = slot4(slot0.items[slot8].data.create_range)

				if slot9 then
					slot0.items[slot8].tf.anchoredPosition = Vector2(slot9[1][1] + math.random() * (slot9[1][2] - slot9[1][1]) / 2, slot9[2][1] + math.random() * (slot9[2][2] - slot9[2][1]) / 2)
				end
			end
		end,
		mixSplitePos = function (slot0, slot1, slot2)
			local slot3
			slot3 = {}

			for slot7 = 1, #slot1 do
				slot8 = slot1[slot7]

				for slot12 = 1, #slot2 do
					table.insert(slot3, {
						slot8,
						slot2[slot12]
					})
				end
			end

			return slot3
		end,
		splitePositions = function (slot0, slot1, slot2)
			local slot3, slot4
			slot3 = {}

			if not slot1 or not slot2 or slot2 < slot1 then
				return nil
			end

			slot4 = (slot2 - slot1) / slot46_0

			for slot8 = 1, slot4 do
				table.insert(slot3, {
					slot1 + (slot8 - 1) * slot46_0,
					slot1 + slot8 * slot46_0
				})
			end

			return slot3
		end,
		getItemByPos = function (slot0, slot1)
			local slot2
			slot2 = slot0:checkPosInCollider(slot1)

			if slot2 then
				if slot2.data.catch_rule then
					if table.contains(slot2.data.catch_rule.state, GetComponent(slot2.tf, typeof(Animator)):GetInteger("state")) then
						slot0:addItemDone(slot2)

						return slot0:createItem(slot0:getItemDataByName(slot2.data.catch_rule.targetName))
					end
				else
					return slot2
				end

				return slot2
			end

			return nil
		end,
		checkPosInCollider = function (slot0, slot1)
			local slot2, slot3, slot7, slot8, slot10, slot11, slot12, slot13
			slot2 = {}
			slot7 = slot1.z
			slot3 = slot0._parentTf:InverseTransformPoint(slot1.x, slot1.y, slot7)

			for slot7 = 1, #slot0.items do
				if slot0.items[slot7].data.catch ~= slot18_0 then
					slot8 = slot0.items[slot7].tf

					if math.abs(slot3.x - slot8.anchoredPosition.x) < slot44_0 and math.abs(slot3.y - slot8.anchoredPosition.y) < slot44_0 and slot0.items[slot7].data.catch ~= slot18_0 and slot0.items[slot7].catchAble then
						table.insert(slot2, slot0.items[slot7])
					end
				end
			end

			for slot7 = 1, #slot2 do
				slot8 = findTF(slot2[slot7].tf, "collider")

				if not slot8 then
					print("can not find collider by" .. slot2[slot7].data.name)
				else
					slot10 = slot8.rect.xMin
					slot11 = slot8.rect.yMin
					slot12 = slot8.rect.width
					slot13 = slot8.rect.height

					if slot0:isPointInMatrix(Vector2(slot10, slot11 + slot13), Vector2(slot10 + slot12, slot11 + slot13), Vector2(slot10 + slot12, slot11), Vector2(slot10, slot11), slot8:InverseTransformPoint(slot1.x, slot1.y, slot1.z)) then
						return slot0:removeItem(slot2[slot7])
					end
				end
			end

			return nil
		end,
		removeItem = function (slot0, slot1)
			for slot5 = 1, #slot0.items do
				if slot0.items[slot5] == slot1 then
					return table.remove(slot0.items, slot5)
				end
			end
		end,
		getCross = function (slot0, slot1, slot2, slot3)
			return (slot2.x - slot1.x) * (slot3.y - slot1.y) - (slot3.x - slot1.x) * (slot2.y - slot1.y)
		end,
		isPointInMatrix = function (slot0, slot1, slot2, slot3, slot4, slot5)
			return slot0:getCross(slot1, slot2, slot5) * slot0:getCross(slot3, slot4, slot5) >= 0 and slot0:getCross(slot2, slot3, slot5) * slot0:getCross(slot4, slot1, slot5) >= 0
		end,
		step = function (slot0)
			local slot5, slot6, slot7
			for slot4 = #slot0.items, 1, -1 do
				slot5 = slot0.items[slot4]

				if slot5.data.act == slot15_0 and slot5.moveAble then
					if not slot5.targetX then
						slot6 = slot5.data.move_range[1]
						slot7 = slot5.data.move_range[2]

						if slot5.tf.anchoredPosition.x == slot6 then
							slot5.targetX = slot7
						elseif slot5.tf.anchoredPosition.x == slot7 then
							slot5.targetX = slot6
						else
							slot5.targetX = math.random() > 0.5 and slot6 or slot7
						end
					else
						slot6 = math.sign(slot5.targetX - slot5.tf.anchoredPosition.x)
						slot5.tf.localScale = Vector3(-1 * slot6 * slot5.direct * math.abs(slot5.tf.localScale.x), slot5.tf.localScale.y, slot5.tf.localScale.z)
						slot5.tf.anchoredPosition = Vector2(slot5.tf.anchoredPosition.x + slot6 * (slot5.targetRemove and slot5.data.release_speed or slot5.data.speed) * Time.deltaTime, slot5.tf.anchoredPosition.y)

						if slot6 == 1 and slot5.targetX <= slot5.tf.anchoredPosition.x or slot6 == -1 and slot5.tf.anchoredPosition.x <= slot5.targetX then
							slot5.tf.anchoredPosition = Vector2(slot5.targetX, slot5.tf.anchoredPosition.y)
							slot5.targetX = nil
						end
					end
				end

				if slot5.data.anim_data then
					slot6 = slot5.data.anim_data.state_change
					slot7 = slot5.data.anim_data.time

					if slot6 and slot7 then
						if not slot5.nextAnimTime then
							slot5.nextAnimTime = math.random(slot7[1], slot7[2])
							slot5.animStateIndex = 1
						elseif slot5.nextAnimTime <= 0 then
							GetComponent(slot5.tf, typeof(Animator)):SetInteger("state", slot6[slot5.animStateIndex])

							slot5.nextAnimTime = math.random(slot7[1], slot7[2])
							slot5.animStateIndex = slot5.animStateIndex + 1
							slot5.animStateIndex = slot5.animStateIndex > #slot6 and 1 or slot5.animStateIndex
						else
							slot5.nextAnimTime = slot5.nextAnimTime - Time.deltaTime
						end
					end
				end

				if slot5.interaction and not slot5.targetRemove then
					if not slot5.interactionTime then
						slot5.interactionTime = math.random() * (slot5.data.interaction.time[2] - slot5.data.interaction.time[1]) + slot5.data.interaction.time[1]
						slot5.interactionName = slot5.data.interaction.parame[math.random(1, #slot5.data.interaction.parame)]
					elseif slot5.interactionTime <= 0 then
						GetComponent(slot5.tf, typeof(Animator)):SetTrigger(slot5.interactionName)

						slot5.interactionTime = nil
						slot5.interactionName = nil
					else
						slot5.interactionTime = slot5.interactionTime - Time.deltaTime
					end
				end

				if slot5.targetRemove and not slot5.targetX then
					table.remove(slot0.items, slot4)
					slot0:destroyItem(slot5)
				end
			end
		end,
		destroyItem = function (slot0, slot1)
			destroy(slot1.tf)
		end,
		destroy = function (slot0)
		end
	}

	slot4:ctor()

	return slot4
end

slot58_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0)
			slot0._boatController = slot0_1
			slot0._itemController = slot1_1
		end,
		start = function (slot0)
		end,
		step = function (slot0)
			local slot2
			if slot0._boatController:inCatch() then
				slot2 = slot0._itemController:getItemByPos(slot0._boatController:getHookPosition())

				if slot2 then
					GetComponent(slot2.tf, typeof(Animator)):SetTrigger("hold")
					slot0._boatController:setCatchItem(slot2)
				end
			end
		end,
		destroy = function (slot0)
		end
	}

	slot2:ctor()

	return slot2
end

slot59_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0)
			slot0._charTpls = findTF(slot0_1, "charTpls")
			slot0._content = findTF(slot0_1, "charContainer/content")
			slot0._event = slot1_1
		end,
		start = function (slot0)
			slot0:clear()

			slot0.chars = {}
			slot0.nextTime = math.random(slot52_0[1], slot52_0[2])
			slot0.showChars = Clone(slot53_0)
		end,
		step = function (slot0)
			if slot0.nextTime <= 0 and #slot0.showChars > 0 then
				table.insert(slot0.chars, slot0:createChar())

				slot0.nextTime = math.random(slot52_0[1], slot52_0[2])
			else
				slot0.nextTime = slot0.nextTime - Time.deltaTime
			end

			slot0:setCharAction()

			for slot4 = #slot0.chars, 1, -1 do
				slot0:stepChar(slot0.chars[slot4])

				if slot0.chars[slot4].removeFlag then
					slot0:removeChar(table.remove(slot0.chars, slot4))
				end
			end
		end,
		stepChar = function (slot0, slot1)
			slot2 = false

			if slot1.posX then
				slot1.tf.anchoredPosition = Vector2(slot1.posX + (slot1.offsetX or 0), 0)

				setActive(slot1.tf, true)

				slot1.posX = nil
				slot1.offsetX = nil
			end

			if slot1.moveToX then
				slot3 = slot1.moveToX + slot1.offsetX
				slot4 = slot1.tf.anchoredPosition
				slot1.tf.anchoredPosition = Vector3(slot4.x + math.sign(slot3 - slot4.x) * slot1.speed, 0)
				slot6 = math.sign(slot4.x - slot3)
				slot7 = math.sign(slot1.tf.anchoredPosition.x - slot3)

				if slot1.tf.anchoredPosition.x == slot3 or slot6 ~= slot7 then
					slot1.moveToX = nil
					slot1.offsetX = nil
				else
					slot2 = true
				end
			end

			if slot1.triggerName or slot1.time then
				if slot1.triggerName and slot1.animator then
					slot1.animator:SetTrigger(slot1.triggerName)

					slot1.triggerName = nil
				end

				slot1.time = slot1.time - Time.deltaTime

				if slot1.triggerName == nil and slot1.time <= 0 then
					slot1.time = nil
				else
					slot2 = true
				end
			end

			slot1.inAction = slot2
		end,
		getRandomMoveX = function (slot0, slot1, slot2)
			return slot1 + math.random(0, slot2 - slot1)
		end,
		removeChar = function (slot0, slot1)
			if slot1.bindChars then
				slot1.bindChars = {}
			end

			destroy(slot1.tf)
		end,
		setCharAction = function (slot0)
			local slot5
			for slot4 = 1, #slot0.chars do
				slot5 = slot0.chars[slot4]

				if not slot5.currentActionInfo and #slot5.actionInfos > 0 and not slot5.inAction then
					if slot5.sync and slot5.bindIds and #slot5.bindIds > 0 then
						slot6 = true

						for slot10, slot11 in ipairs(slot5.bindChars) do
							if slot11.inAction or not slot11.sync then
								slot6 = false
							end
						end

						if slot6 then
							slot5.currentActionInfo = table.remove(slot5.actionInfos, 1)

							for slot11, slot12 in ipairs(slot5.bindChars) do
								slot12.sync = false
							end
						end
					elseif not slot5.sync then
						slot5.currentActionInfo = table.remove(slot5.actionInfos, 1)
					end
				end

				if slot5.currentActionInfo and not slot5.currentActionInfo.sync then
					slot0:addCharAction(slot5)
				elseif slot5.currentActionInfo and slot5.currentActionInfo.sync and slot5.bindIds then
					slot0:addCharAction(slot5)

					for slot9, slot10 in ipairs(slot5.bindChars) do
						if slot10 and slot10.currentActionInfo and slot10.currentActionInfo.sync then
							slot0:addBindCharAction(slot5, slot10)
						end
					end
				elseif not slot5.currentActionInfo and #slot5.actionInfos == 0 and not slot5.inAction then
					slot5.removeFlag = true
				end
			end
		end,
		addBindCharAction = function (slot0, slot1, slot2)
			if slot2.currentActionInfo.type == slot49_0 then
				slot2.moveToX = slot1.moveToX
				slot2.offsetX = slot2.currentActionInfo.offsetX or 0
			elseif slot2.currentActionInfo.type == slot48_0 then
				-- Nothing
			elseif slot2.currentActionInfo.type == slot50_0 then
				-- Nothing
			end

			slot2.sync = slot2.currentActionInfo.sync
			slot2.currentActionInfo = nil
			slot2.inAction = true
		end,
		addCharAction = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot1.currentActionInfo.type

			if slot2 == slot49_0 then
				slot3 = nil

				if slot1.currentActionInfo.moveToX then
					slot3 = slot0:getRandomMoveX(slot1.currentActionInfo.moveToX[1], slot1.currentActionInfo.moveToX[2])
				end

				slot1.moveToX = slot3 or 0
				slot1.offsetX = slot1.currentActionInfo.offsetX or 0
			elseif slot2 == slot48_0 then
				slot1.posX = slot1.currentActionInfo.posX or 0
				slot1.offsetX = slot1.currentActionInfo.offsetX or 0
			elseif slot2 == slot50_0 then
				slot1.triggerName = slot1.currentActionInfo.trigger
				slot1.time = slot1.currentActionInfo.time or 0
			end

			slot1.sync = slot1.currentActionInfo.sync
			slot1.inAction = true
			slot1.currentActionInfo = nil
		end,
		createChar = function (slot0, slot1)
			local slot2, slot3
			slot2 = {}
			slot3 = Clone(slot1)
			slot3 = slot3 or slot0:getRandomData()

			if not slot3 then
				return
			end

			slot2.data = slot3
			slot2.id = slot3.id
			slot2.bindIds = slot3.bindIds
			slot2.bindChars = {}
			slot2.actionInfos = slot3.actions
			slot2.speed = slot3.speed
			slot2.tf = slot0:getCharTf(slot3.tf)
			slot2.animator = GetComponent(findTF(slot2.tf, "anim"), typeof(Animator))
			slot2.dft = GetComponent(findTF(slot2.tf, "anim"), typeof(DftAniEvent))
			slot2.currentActionInfo = nil
			slot2.posX = nil
			slot2.moveToX = nil
			slot2.offsetX = nil
			slot2.triggerName = nil
			slot2.time = nil
			slot2.inAction = false
			slot2.removeFlag = false

			if slot2.bindIds then
				for slot7 = 1, #slot2.bindIds do
					slot8 = slot0:createChar(slot0:getCharDataById(slot2.bindIds[slot7]))

					table.insert(slot0.chars, slot8)
					table.insert(slot2.bindChars, slot8)
				end
			end

			return slot2
		end,
		getRandomData = function (slot0)
			if slot0.showChars and #slot0.showChars > 0 then
				return slot0:getCharDataById(table.remove(slot0.showChars, math.random(1, #slot0.showChars)))
			end

			return nil
		end,
		getCharDataById = function (slot0, slot1)
			for slot5, slot6 in ipairs(slot51_0) do
				if slot6.id == slot1 then
					return Clone(slot6)
				end
			end
		end,
		getCharTf = function (slot0, slot1)
			slot2 = tf(instantiate(findTF(slot0._charTpls, slot1)))

			SetParent(slot2, slot0._content)
			SetActive(slot2, false)

			return slot2
		end,
		clear = function (slot0)
			if slot0.chars then
				for slot4 = #slot0.chars, 1, -1 do
					slot0:removeChar(table.remove(slot0.chars, slot4))
				end

				slot0.chars = {}
			end
		end
	}

	slot2:ctor()

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "CatchTreasureGameUI"
end

slot0_0.getBGM = function(slot0)
	return slot1_0
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:updateMenuUI()
	slot0:openMenuUI()
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot10_0, function (slot0, slot1, slot2)
		if slot0_1.itemController then
			slot0_1.itemController:addItemDone(slot1, slot2)
		end

		slot0_1:addScore(slot1.data.score, slot1.data.time)
	end)
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot0_1.dropData = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop_ids
	slot1 = Application.targetFrameRate or 60

	if slot1 > 60 then
		slot1 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot1, -1)
end

slot0_0.initUI = function(slot0_1)
	local slot2, slot3, slot8, slot11
	slot0_1.backSceneTf = findTF(slot0_1._tf, "scene_container/scene_background")
	slot0_1.sceneTf = findTF(slot0_1._tf, "scene_container/scene")
	slot0_1.bgTf = findTF(slot0_1._tf, "bg")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))

	slot0_1.countDft:SetTriggerEvent(function ()
	end)
	slot0_1.countDft:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:gameStart()
	end)
	SetActive(slot0_1.countUI, false)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	GetComponent(findTF(slot0_1.leaveUI, "ad/desc"), typeof(Image)):SetNativeSize()
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1:onGameOver(false)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
	end, SFX_CANCEL)
	SetActive(slot0_1.leaveUI, false)

	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	GetComponent(findTF(slot0_1.pauseUI, "ad/desc"), typeof(Image)):SetNativeSize()
	onButton(slot0_1, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_CANCEL)
	SetActive(slot0_1.pauseUI, false)

	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		setActive(slot0_1.settlementUI, false)
		slot0_1:openMenuUI()
	end, SFX_CANCEL)
	SetActive(slot0_1.settlementUI, false)

	slot0_1.menuUI = findTF(slot0_1._tf, "pop/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.titleDesc = findTF(slot0_1.menuUI, "desc")

	GetComponent(slot0_1.titleDesc, typeof(Image)):SetNativeSize()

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
			helps = pg.gametip[slot9_0].tip
		})
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:readyStart()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "home"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_CANCEL)

	slot2 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}
	slot3 = slot0_1.dropData

	for slot7 = 1, 7 do
		local slot9_1, slot12_1
		slot8 = slot7
		slot9_1 = tf(instantiate(slot2))
		slot9_1.name = "battleItem_" .. slot7

		setParent(slot9_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))
		GetSpriteFromAtlasAsync(slot8_0, "buttomDesc" .. slot7, function (slot0)
			if slot0 then
				setImageSprite(findTF(slot9_1, "state_open/bg"), slot0, true)
				setImageSprite(findTF(slot9_1, "state_clear/bg"), slot0, true)
				setImageSprite(findTF(slot9_1, "state_current/bg"), slot0, true)
				setImageSprite(findTF(slot9_1, "state_closed/bg"), slot0, true)
			end
		end)

		slot11 = findTF(slot9_1, "icon")
		slot12_1 = {
			type = slot3[slot7][1],
			id = slot3[slot7][2],
			count = slot3[slot7][3]
		}

		updateDrop(slot11, slot12_1)
		onButton(slot0_1._event, slot11, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot12_1)
		end, SFX_PANEL)
		table.insert(slot0_1.dropItems, slot11)
		setActive(slot9_1, true)
		table.insert(slot0_1.battleItems, slot9_1)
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

	slot0_1.dragDelegate = GetOrAddComponent(slot0_1.sceneTf, "EventTriggerListener")
	slot0_1.dragDelegate.enabled = true

	slot0_1.dragDelegate:AddPointDownFunc(function (slot0, slot1)
		if slot0_1.boatController then
			slot0_1.boatController:throw()
		end
	end)

	slot0_1.gameTimeS = findTF(slot0_1.gameUI, "top/time/s")
	slot0_1.scoreTf = findTF(slot0_1.gameUI, "top/score")
	slot0_1.boatController = slot56_0(slot0_1.sceneTf, slot0_1)
	slot0_1.itemController = slot57_0(slot0_1.sceneTf, slot0_1.backSceneTf, slot0_1:getGameUsedTimes(), slot0_1)
	slot0_1.catchController = slot58_0(slot0_1.boatController, slot0_1.itemController)
	slot0_1.charController = slot59_0(slot0_1.backSceneTf, slot0_1)
	slot0_1.sceneScoreTf = findTF(slot0_1.sceneTf, "scoreTf")

	setActive(slot0_1.sceneScoreTf, false)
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

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4, slot5
	slot1 = slot0:getGameUsedTimes()
	slot2 = slot0:getGameTimes()

	for slot6 = 1, 7 do
		setActive(findTF(slot0.battleItems[slot6], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_current"), false)

		if slot6 <= slot1 then
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_clear/icon"))
			setActive(slot0.dropItems[slot6], true)
			setActive(findTF(slot0.battleItems[slot6], "state_clear"), true)
		elseif slot6 == slot1 + 1 and slot2 >= 1 then
			setActive(findTF(slot0.battleItems[slot6], "state_current"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_current/icon"))
			setActive(slot0.dropItems[slot6], true)
		elseif slot1 < slot6 and slot6 <= slot1 + slot2 then
			setActive(findTF(slot0.battleItems[slot6], "state_open"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_open/icon"))
			setActive(slot0.dropItems[slot6], true)
		else
			setActive(findTF(slot0.battleItems[slot6], "state_closed"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_closed/icon"))
			setActive(slot0.dropItems[slot6], true)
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

	slot5 = slot0:GetMGData():GetRuntimeData("elements")

	setText(findTF(slot0.menuUI, "high"), slot5 and #slot5 > 0 and slot5[1] or 0)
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
	setActive(findTF(slot0._tf, "scene_container"), false)
	setActive(findTF(slot0.bgTf, "on"), true)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
	slot0:updateMenuUI()
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneTf, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.menuUI, false)
	setActive(slot0.gameUI, false)
end

slot0_0.readyStart = function(slot0)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_0)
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

slot0_0.gameStart = function(slot0)
	setActive(findTF(slot0._tf, "scene_container"), true)
	setActive(findTF(slot0.bgTf, "on"), false)
	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.playerPosIndex = 2
	slot0.gameStepTime = 0
	slot0.heart = 3
	slot0.gameTime = slot7_0

	SetActive(slot0.sceneScoreTf, false)

	if slot0.boatController then
		slot0.boatController:start()
	end

	if slot0.itemController then
		slot0.itemController:start()
	end

	if slot0.catchController then
		slot0.catchController:start()
	end

	if slot0.charController then
		slot0.charController:start()
	end

	slot0:updateGameUI()
	slot0:timerStart()
end

slot0_0.transformColor = function(slot0, slot1)
	return Color.New(tonumber(string.sub(slot1, 1, 2), 16) / 255, tonumber(string.sub(slot1, 3, 4), 16) / 255, tonumber(string.sub(slot1, 5, 6), 16) / 255)
end

slot0_0.addScore = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	if slot1 and slot1 > 0 or slot2 and slot2 > 0 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot5_0)
	elseif slot1 and slot1 < 0 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot6_0)
	end

	setActive(slot0.sceneScoreTf, false)

	slot3 = findTF(slot0.sceneScoreTf, "img")
	slot4 = GetComponent(slot3, typeof(Text))
	slot5 = "6f1807"

	if slot1 then
		slot6 = nil

		for slot10 = 1, #slot47_0 do
			if slot1 and slot47_0[slot10].score <= slot1 then
				slot5 = slot47_0[slot10].color
				slot6 = slot47_0[slot10].font

				break
			end
		end

		slot5 = slot0:transformColor(slot5)
		slot0.scoreNum = slot0.scoreNum + slot1

		setText(slot3, (slot1 >= 0 and "+" or "") .. slot1)

		slot4.fontSize = slot6 or 40

		setTextColor(slot3, slot5)
	end

	if slot2 then
		slot5 = slot0:transformColor("66f2fb")
		slot4.fontSize = 40

		setTextColor(slot3, slot5)

		if slot0.gameTime > 0 then
			slot0.gameTime = slot0.gameTime + slot2
		end

		setText(slot3, (slot2 > 0 and "+" or "") .. slot2 .. "s")
	end

	setActive(slot0.sceneScoreTf, true)
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot0.gameTime = slot0.gameTime - Time.deltaTime
	slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime

	if slot0.boatController then
		slot0.boatController:step()
	end

	if slot0.itemController then
		slot0.itemController:step()
	end

	if slot0.catchController then
		slot0.catchController:step()
	end

	if slot0.charController then
		slot0.charController:step()
	end

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot0:updateGameUI()

	if slot0.gameTime <= 0 then
		slot0:onGameOver(true)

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

slot0_0.onGameOver = function(slot0_1, slot1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)

	if slot0_1.boatController then
		slot0_1.boatController:gameOver()
	end

	LeanTween.delayedCall(go(slot0_1._tf), 2, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showSettlement()
	end))
	slot0_1:emit(BaseMiniGameMediator.GAME_FINISH_TRACKING, {
		game_id = slot0_1:GetMGData().id,
		hub_id = slot0_1:GetMGHubData().id,
		isComplete = slot1 and 1 or 0
	})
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
	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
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
