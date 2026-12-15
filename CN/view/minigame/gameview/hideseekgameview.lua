local slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot27, slot28, slot29, slot30, slot31, slot32, slot33, slot34, slot35, slot51, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot46_0, slot47_0, slot48_0, slot49_0, slot50_0, slot52_0, slot53_0, slot54_0, slot55_0, slot56_0, slot57_0
slot0_0 = class("HideSeekGameView", import("..BaseMiniGameView"))
slot1_0 = "bar-soft"
slot2_0 = "event:/ui/ddldaoshu2"
slot3_0 = "event:/ui/break_out_full"
slot4_0 = "hideseekgameui_atlas"
slot5_0 = 60
slot6_0 = {
	{
		25,
		0.8,
		1
	},
	{
		45,
		1.2,
		1.4
	},
	{
		60,
		1.6,
		1.8
	}
}
slot7_0 = 100
slot8_0 = 2
slot9_0 = 50
slot10_0 = 400
slot11_0 = 400
slot12_0 = "on_touch_furniture"
slot13_0 = 1
slot14_0 = 2
slot15_0 = 3
slot16 = 4
slot17 = "HideSeekBath"
slot18 = "HideSeekBed"
slot19 = "HideSeekFridge"
slot20 = "HideSeekHakoCL"
slot21 = "HideSeekHakoCR"
slot22 = "HideSeekUpR"
slot23 = "HideSeekUpL"
slot24 = "HideSeekDeskUnder"
slot25 = "HideSeekSofaS"
slot26 = "HideSeekSofaL"
slot27 = "HideSeekHakoSL"
slot28 = "HideSeekHakoSR"
slot29 = "HideSeekHakoML"
slot30 = "HideSeekHakoMR"
slot31 = "HideSeekDeskSR"
slot32 = "HideSeekDeskSL"
slot33 = "HideSeekDeskStudyL"
slot34 = "HideSeekDeskStudyR"
slot35 = "HideSeekCushion"
slot36_0 = "ui/minigameui/hideseek"
slot37_0 = 3
slot38_0 = {
	0,
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8
}
slot39_0 = {
	{
		name = "furniture_bath",
		pos_data_list = {
			{
				pos_name = "posBath",
				anim_name = slot17
			}
		},
		type = slot13_0
	},
	{
		name = "furniture_bed",
		weight = 0.2,
		pos_data_list = {
			{
				pos_name = "posBed",
				anim_name = slot18
			}
		},
		type = slot14_0
	},
	{
		defaut_char_index = 9,
		name = "furniture_Fridge",
		time = 3,
		defaut_trigger = true,
		weight = 0.15,
		pos_data_list = {
			{
				pos_name = "posFridge",
				anim_name = slot19
			}
		},
		type = slot15_0
	},
	{
		hide = true,
		name = "furniture_Hako_L1",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posHakoCL",
				anim_name = slot20
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Cook",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posUpR",
				anim_name = slot22
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Desk_Dining",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posUnder",
				anim_name = slot24
			},
			{
				pos_name = "posUpR",
				anim_name = slot22
			},
			{
				pos_name = "posUpL",
				anim_name = slot23
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Sofa_S",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posSofaS",
				anim_name = slot25
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Sofa_L",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posSofaL",
				anim_name = slot26
			},
			{
				pos_name = "posUpL",
				anim_name = slot23
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Hako_S1_3",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posHakoSL",
				anim_name = slot27
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Desk_S",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posDeskSL",
				anim_name = slot32
			},
			{
				pos_name = "posDeskSR",
				anim_name = slot31
			},
			{
				pos_name = "posDeskUnder",
				anim_name = slot24
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Hako_L2",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posHakoCL",
				anim_name = slot20
			},
			{
				pos_name = "posHakoCR",
				anim_name = slot21
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Desk_Study",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posDeskStudyL",
				anim_name = slot33
			},
			{
				pos_name = "posDeskStudyR",
				anim_name = slot34
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Hako_M1",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posHakoML",
				anim_name = slot29
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Hako_M2",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posHakoMR",
				anim_name = slot30
			}
		},
		type = slot13_0
	},
	{
		hide = true,
		name = "furniture_Hako_S2",
		time = 4,
		pos_data_list = {
			{
				pos_name = "posHakoSR",
				anim_name = slot28
			}
		},
		type = slot13_0
	},
	{
		name = "furniture_Manjuu_cushion",
		pos_data_list = {
			{
				pos_name = "posCushion",
				anim_name = slot35
			}
		},
		type = slot13_0,
		hide_tfs = {
			"img"
		}
	}
}
slot40_0 = {
	HideSeekBath = {
		prefab = "hideseekbath.prefab",
		name = slot17,
		ignore_char = {}
	},
	HideSeekBed = {
		prefab = "hideseekbed.prefab",
		name = slot18,
		ignore_char = {}
	},
	HideSeekFridge = {
		prefab = "hideseekfridge.prefab",
		name = slot19,
		ignore_char = {}
	},
	HideSeekHakoCL = {
		prefab = "hideseekhakocl.prefab",
		name = slot20,
		ignore_char = {}
	},
	HideSeekHakoCR = {
		prefab = "hideseekhakocr.prefab",
		name = slot21,
		ignore_char = {}
	},
	HideSeekUpR = {
		prefab = "hideseekupr.prefab",
		name = slot22,
		ignore_char = {}
	},
	HideSeekUpL = {
		prefab = "hideseekupl.prefab",
		name = slot23,
		ignore_char = {}
	},
	HideSeekDeskUnder = {
		prefab = "hideseekdeskunder.prefab",
		name = slot24,
		ignore_char = {}
	},
	HideSeekSofaS = {
		prefab = "hideseeksofas.prefab",
		name = slot25,
		ignore_char = {}
	},
	HideSeekSofaL = {
		prefab = "hideseeksofal.prefab",
		name = slot26,
		ignore_char = {}
	},
	HideSeekHakoSL = {
		prefab = "hideseekhakosl.prefab",
		name = slot27,
		ignore_char = {}
	},
	HideSeekHakoSR = {
		prefab = "hideseekhakosr.prefab",
		name = slot28,
		ignore_char = {}
	},
	HideSeekDeskSL = {
		prefab = "hideseekdesksl.prefab",
		name = slot32,
		ignore_char = {}
	},
	HideSeekDeskSR = {
		prefab = "hideseekdesksr.prefab",
		name = slot31,
		ignore_char = {}
	},
	HideSeekDeskStudyL = {
		prefab = "hideseekdeskstudyl.prefab",
		name = slot33,
		ignore_char = {}
	},
	HideSeekDeskStudyR = {
		prefab = "hideseekdeskstudyr.prefab",
		name = slot34,
		ignore_char = {}
	},
	HideSeekHakoML = {
		prefab = "hideseekhakoml.prefab",
		name = slot29,
		ignore_char = {}
	},
	HideSeekHakoMR = {
		prefab = "hideseekhakomr.prefab",
		name = slot30,
		ignore_char = {}
	},
	HideSeekCushion = {
		prefab = "hideseekcushion.prefab",
		name = slot35,
		ignore_char = {}
	}
}
slot41_0 = 0.1
slot42_0 = {
	-475,
	652
}
slot43_0 = {
	-335,
	290
}
slot44_0 = Vector2(150, -200)
slot45_0 = "hideseektv.prefab"
slot46_0 = {}

slot47_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0)
			local slot6
			slot0._event = slot1_1
			slot0._sceneTf = slot0_1
			slot0._tplContainer = findTF(slot0_1, "tplPos")
			slot46_0 = Clone(slot38_0)
			slot0._furnituresPools = {}

			for slot4 = 1, #slot39_0 do
				slot6 = findTF(slot0._sceneTf, slot39_0[slot4].name)

				table.insert(slot0._furnituresPools, {
					activeIndex = 0,
					data = Clone(slot39_0[slot4]),
					tf = slot6
				})
			end

			slot0._unActiveFurnitures = {}
			slot0._activeFurnitures = {}
			slot0._furnitureAnimTfPool = {}
			slot0._animTplDic = {}
		end,
		start = function (slot0)
			local slot5
			slot0.timeStep = 0

			slot0:clear()

			slot0.timeAppear = 0
			slot0.additiveScore = slot7_0

			for slot4 = #slot0._furnituresPools, 1, -1 do
				slot5 = slot0._furnituresPools[slot4]

				if slot5.data.type == slot14_0 then
					if math.random() <= slot5.data.weight then
						slot0:appearChar(slot5.data.name)
					end

					slot5.initFlag = true

					table.insert(slot0._unActiveFurnitures, slot0:getFunitureFromPool(slot5.data.name))
				elseif slot5.data.type == slot15_0 then
					slot0:appearChar(slot5.data.name)
				end
			end
		end,
		step = function (slot0)
			local slot1, slot2, slot6, slot7
			slot0.timeStep = slot0.timeStep + Time.deltaTime
			slot1 = false

			if slot0.timeAppear <= 0 then
				slot1 = true
				slot2 = slot5_0 - slot0.timeStep
				slot0.timeAppear = nil

				for slot6 = 1, #slot6_0 do
					if not slot0.timeAppear and slot2 < slot6_0[slot6][1] or slot6 == #slot6_0 then
						slot7 = slot6_0[slot6][2]
						slot0.timeAppear = math.random() * (slot6_0[slot6][3] - slot7) + slot7

						break
					end
				end

				slot0.timeAppear = not slot0.timeAppear and 2 or slot0.timeAppear
			else
				slot0.timeAppear = slot0.timeAppear - Time.deltaTime
			end

			for slot5 = #slot0._activeFurnitures, 1, -1 do
				slot6 = slot0._activeFurnitures[slot5]

				if slot6.time then
					slot6.time = slot6.time - Time.deltaTime

					if slot6.time <= 0 then
						slot0:setFurnitureTimeEvent(slot6)
					end
				end
			end

			if slot1 then
				slot0:appearChar()
			end
		end,
		setFurnitureTimeEvent = function (slot0, slot1)
			if slot1.data.type == slot15_0 then
				slot0:returnCharIndex(slot1.charIndex)

				if math.random() <= slot1.data.weight and #slot46_0 > 0 then
					slot1.charIndex = table.remove(slot46_0, math.random(1, #slot46_0))
				else
					slot1.charIndex = slot1.data.defaut_char_index
				end

				slot1.readyToRemove = false
				slot1.time = slot1.data.time

				GetComponent(findTF(slot1.animTf, "anim"), typeof(Animator)):SetInteger("charIndex", slot1.charIndex)
			elseif slot1.data.type == slot13_0 then
				if slot1.data.hide and not slot1.readyToRemove then
					slot1.time = 2
					slot1.readyToRemove = true

					GetComponent(findTF(slot1.animTf, "anim"), typeof(Animator)):SetTrigger("hide")
				else
					slot0:returnFurniture(slot1)
				end
			elseif slot1.data.type == slot14_0 then
				if slot1.charIndex then
					slot0:returnCharIndex(slot1.charIndex)

					if slot1.animTf then
						setActive(findTF(slot1.animTf, "collider"), false)
					end

					slot1.charIndex = nil
					slot1.time = nil
				end
			else
				slot0:returnFurniture(slot1)
			end
		end,
		returnCharIndex = function (slot0, slot1)
			if not table.contains(slot46_0, slot1) and table.contains(slot38_0, slot1) then
				table.insert(slot46_0, slot1)
			end
		end,
		appearChar = function (slot0_2, slot1)
			local slot3, slot4, slot7, slot8, slot9, slot2_2, slot5_2, slot6_2
			if #slot46_0 <= 0 then
				return
			end

			if #slot0_2._furnituresPools <= 0 then
				return
			end

			slot2_2 = nil

			if slot1 then
				slot2_2 = slot0_2:getFunitureFromPool(slot1)
			end

			slot2_2 = slot2_2 or table.remove(slot0_2._furnituresPools, math.random(1, #slot0_2._furnituresPools))
			slot3 = slot2_2.data
			slot4 = slot3.pos_data_list[math.random(1, #slot3.pos_data_list)]
			slot5_2 = slot4.pos_name
			slot6_2 = slot4.anim_name
			slot7 = slot0_2:getActiveIndex()
			slot8 = slot40_0[slot6_2]

			if not slot8 then
				print("警告，没有找到" .. slot6_2 .. "的动画数据")
				slot0_2:returnFurniture(slot2_2)

				return
			end

			slot9 = nil
			slot9 = (slot2_2.data.type ~= slot15_0 or slot2_2.data.defaut_char_index) and table.remove(slot46_0, math.random(1, #slot46_0))
			slot2_2.charIndex = slot9

			if table.contains(slot8.ignore_char, slot9) then
				slot0_2:returnFurniture(slot2_2)

				return
			elseif slot2_2.data.type == slot14_0 and slot2_2.initFlag then
				slot0_2:returnFurniture(slot2_2)

				return
			end

			slot2_2.posData = slot4
			slot2_2.activeIndex = slot7
			slot2_2.animData = slot8

			table.insert(slot0_2._activeFurnitures, slot2_2)
			slot0_2:getAnimTfByPosData(slot4, slot7, function (slot0, slot1)
				if slot1 ~= slot2_2.activeIndex then
					slot0_2:returnAnimTf(slot6_2, slot0)

					return
				end

				if slot2_2.data.hide_tfs then
					for slot5 = 1, #slot2_2.data.hide_tfs do
						setActive(findTF(slot2_2.tf, slot2_2.data.hide_tfs[slot5]), false)
					end
				end

				SetParent(slot0, findTF(slot2_2.tf, slot5_2))
				setActive(slot0, true)
				setActive(findTF(slot0, "collider"), true)

				slot0.anchoredPosition = Vector2(0, 0)
				slot2_2.animTf = slot0

				slot0_2:prepareAnim(slot2_2)
			end)
		end,
		getFunitureFromPool = function (slot0, slot1)
			for slot5 = 1, #slot0._furnituresPools do
				if slot0._furnituresPools[slot5].data.name == slot1 then
					return table.remove(slot0._furnituresPools, slot5)
				end
			end

			return nil
		end,
		prepareAnim = function (slot0_2, slot1_2)
			local slot2, slot3, slot4_2
			if not slot1_2.animData or not slot1_2.animTf then
				return
			end

			slot2 = slot1_2.animData
			slot3 = slot1_2.animTf
			slot1_2.time = slot1_2.data.time
			slot4_2 = GetComponent(findTF(slot3, "anim"), typeof(Animator))

			slot4_2:SetInteger("charIndex", slot1_2.charIndex)

			if slot1_2.data.type ~= slot15_0 then
				slot4_2:SetTrigger("trigger")
			end

			GetOrAddComponent(findTF(slot3, "collider"), typeof(EventTriggerListener)):AddPointDownFunc(function (slot0, slot1, slot2)
				local slot3, slot4
				if slot1_2.readyToRemove then
					return
				end

				if slot1_2.data.type == slot15_0 and slot1_2.data.defaut_char_index == slot1_2.charIndex and not slot1_2.data.defaut_trigger then
					return
				end

				slot3 = false

				if slot1_2.data.type == slot15_0 and slot1_2.data.defaut_char_index == slot1_2.charIndex then
					slot3 = true
				end

				if not slot3 then
					slot4 = slot0_2:getScore()

					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)
					slot0_2._event:emit(slot12_0, {
						score = slot4,
						pos = slot1.position
					})
				end

				slot1_2.readyToRemove = true

				slot4_2:SetTrigger("next")

				slot1_2.time = slot1_2.data.time or 3
			end)
		end,
		getScore = function (slot0)
			if not slot0.additiveScore then
				slot0.additiveScore = slot7_0
			end

			if slot0.scoreTime and slot0.timeStep - slot0.scoreTime < slot8_0 then
				slot0.additiveScore = slot0.additiveScore + slot9_0
			else
				slot0.additiveScore = slot7_0
			end

			if slot10_0 <= slot0.additiveScore then
				slot0.additiveScore = slot10_0
			end

			slot0.scoreTime = slot0.timeStep

			return slot0.additiveScore
		end,
		getAnimTfByPosData = function (slot0, slot1, slot2, slot3)
			local slot4
			slot4 = slot1.anim_name

			if slot0._furnitureAnimTfPool and slot0._furnitureAnimTfPool[slot4] and #slot0._furnitureAnimTfPool[slot4] > 0 then
				slot3(table.remove(slot0._furnitureAnimTfPool[slot4], 1), slot2)

				return
			end

			return slot0:createAnimTf(slot4, slot2, slot3)
		end,
		returnFurniture = function (slot0, slot1)
			if not slot1 then
				return
			end

			if slot1.charIndex then
				slot0:returnCharIndex(slot1.charIndex)

				slot1.charIndex = nil
			end

			if slot1.animData and slot1.animTf then
				slot0:returnAnimTf(slot1.animData.name, slot1.animTf)
			end

			if slot1.data.hide_tfs then
				for slot5 = 1, #slot1.data.hide_tfs do
					setActive(findTF(slot1.tf, slot1.data.hide_tfs[slot5]), true)
				end
			end

			slot1.animTf = nil
			slot1.animData = nil
			slot1.activeIndex = nil
			slot1.readyToRemove = false
			slot1.time = nil

			for slot5 = #slot0._activeFurnitures, 1, -1 do
				if slot0._activeFurnitures[slot5] == slot1 then
					table.insert(slot0._furnituresPools, table.remove(slot0._activeFurnitures, slot5))
				end
			end

			for slot5 = #slot0._unActiveFurnitures, 1, -1 do
				if slot0._unActiveFurnitures[slot5] == slot1 then
					table.insert(slot0._furnituresPools, table.remove(slot0._unActiveFurnitures, slot5))
				end
			end

			slot2 = false

			for slot6 = 1, #slot0._furnituresPools do
				if slot0._furnituresPools[slot6] == slot1 then
					slot2 = true
				end
			end

			if not slot2 then
				table.insert(slot0._furnituresPools, slot1)
			end
		end,
		returnAnimTf = function (slot0, slot1, slot2)
			if not slot0._furnitureAnimTfPool[slot1] then
				slot0._furnitureAnimTfPool[slot1] = {}
			end

			setActive(slot2, false)
			table.insert(slot0._furnitureAnimTfPool[slot1], slot2)
		end,
		createAnimTf = function (slot0_2, slot1, slot2_2, slot3_2)
			local slot4, slot5, slot6_2
			slot4 = slot40_0[slot1]

			if not slot4 then
				return nil
			end

			slot5 = slot4.prefab
			slot6_2 = slot4.name

			if slot0_2._animTplDic[slot6_2] then
				slot3_2(tf(Instantiate(slot0_2._animTplDic[slot6_2])), slot2_2)
			else
				LoadAnyAsync(slot36_0 .. "/" .. slot5, "", typeof(GameObject), function (slot0)
					if not slot0 then
						print("找不到资源" .. slot6_2)

						return
					end

					if slot0_2.destroyFlag then
						Destroy(slot0)

						return
					end

					slot0_2._animTplDic[slot6_2] = slot0

					SetParent(tf(slot0), slot0_2._tplContainer)
					slot3_2(tf(Instantiate(slot0_2._animTplDic[slot6_2])), slot2_2)
				end)
			end
		end,
		getActiveIndex = function (slot0)
			if not slot0._activeIndex then
				slot0._activeIndex = 0
			end

			slot0._activeIndex = slot0._activeIndex + 1

			return slot0._activeIndex
		end,
		clear = function (slot0)
			local slot5
			for slot4 = #slot0._activeFurnitures, 1, -1 do
				slot0:returnFurniture(slot0._activeFurnitures[slot4])
			end

			for slot4 = #slot0._unActiveFurnitures, 1, -1 do
				slot0:returnFurniture(slot0._unActiveFurnitures[slot4])
			end

			for slot4 = 1, #slot0._furnituresPools do
				slot5 = slot0._furnituresPools[slot4]

				if slot5.data.type == slot14_0 then
					slot5.initFlag = false
				end
			end

			slot0._activeFurnitures = {}
			slot46_0 = Clone(slot38_0)
		end,
		destroy = function (slot0)
			local slot5
			slot0:clear()

			for slot4 = 1, #slot0._furnitureAnimTfPool do
				slot5 = slot0._furnitureAnimTfPool[slot4].animTf

				if slot5 then
					ClearEventTrigger(GetOrAddComponent(findTF(slot5, "collider"), typeof(EventTriggerListener)))
				end
			end

			slot0.destroyFlag = true
		end
	}

	slot2:ctor()

	return slot2
end

slot48_0 = {
	{
		name = "posMoveRole_1",
		start = true,
		switch_parent = true,
		finish = true,
		finish_weight = 1,
		next = {
			"posMoveRole_2"
		}
	},
	{
		finish = false,
		name = "posMoveRole_2",
		start = false,
		next = {
			"posMoveRole_1",
			"posMoveRole_3",
			"posMoveRole_4"
		}
	},
	{
		name = "posMoveRole_3",
		start = false,
		finish = false,
		finish_weight = 1,
		next = {
			"posMoveRole_2",
			"posMoveRole_5"
		}
	},
	{
		name = "posMoveRole_4",
		start = true,
		finish = true,
		finish_weight = 1,
		next = {
			"posMoveRole_2"
		}
	},
	{
		name = "posMoveRole_5",
		start = false,
		finish = false,
		finish_weight = 1,
		next = {
			"posMoveRole_3",
			"posMoveRole_6",
			"posMoveRole_9"
		}
	},
	{
		name = "posMoveRole_6",
		start = false,
		finish = false,
		finish_weight = 1,
		next = {
			"posMoveRole_5",
			"posMoveRole_7",
			"posMoveRole_8"
		}
	},
	{
		name = "posMoveRole_7",
		start = true,
		switch_parent = true,
		finish = true,
		finish_weight = 1,
		next = {
			"posMoveRole_6"
		}
	},
	{
		name = "posMoveRole_8",
		start = true,
		finish = true,
		finish_weight = 1,
		next = {
			"posMoveRole_6"
		}
	},
	{
		name = "posMoveRole_9",
		start = true,
		finish = true,
		finish_weight = 1,
		next = {
			"posMoveRole_5"
		}
	}
}
slot49_0 = {
	5,
	10
}
slot50_0 = 300
slot51 = 200

slot52_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			local slot4, slot5
			slot0_2._tf = slot0_1
			slot0_2._event = slot1_1
			slot0_2._roleTf = findTF(slot0_2._tf, "fushun")
			slot0_2._roleAnimator = GetComponent(findTF(slot0_2._roleTf, "img/anim"), typeof(Animator))
			slot0_2._dftEvent = GetComponent(findTF(slot0_2._roleTf, "img/anim"), typeof(DftAniEvent))

			slot0_2._dftEvent:SetEndEvent(function (slot0)
				setActive(slot0_2._roleTf, false)
				slot0_2:clear()
			end)

			slot4 = EventTriggerListener
			slot0_2._eventTrigger = GetOrAddComponent(findTF(slot0_2._roleTf, "img/collider"), typeof(slot4))

			slot0_2._eventTrigger:AddPointDownFunc(function (slot0, slot1, slot2)
				if slot0_2.removeRoleFlag then
					return
				end

				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)
				slot0_2._event:emit(slot12_0, {
					score = slot11_0,
					pos = slot1.position
				})

				slot0_2.removeRoleFlag = true

				slot0_2:setRoleAnimatorTrigger("touch")
			end)

			slot0_2._roleShowData = {}
			slot0_2._roleShowStartData = {}

			for slot4 = 1, #slot48_0 do
				if slot48_0[slot4].start then
					table.insert(slot0_2._roleShowStartData, Clone(slot48_0[slot4]))
				end

				slot5 = Clone(slot48_0[slot4])
				slot0_2._roleShowData[slot5.name] = slot5
			end

			slot0_2._active = false
			slot0_2._targetPos = Vector2(0, 0)
			slot0_2._currentTargetData = nil
			slot0_2._currentTargetPos = nil
		end,
		setRoleAnimatorTrigger = function (slot0, slot1, slot2)
			if not slot2 then
				slot0._roleAnimator:SetTrigger(slot1)
			else
				slot0._roleAnimator:ResetTrigger(slot1)
			end
		end,
		start = function (slot0)
			slot0.showTime = math.random() * (slot49_0[2] - slot49_0[1]) + slot49_0[1]

			slot0:clear()
		end,
		step = function (slot0)
			local slot1, slot2, slot3
			if slot0.showTime > 0 then
				slot0.showTime = slot0.showTime - Time.deltaTime

				if slot0.showTime <= 0 then
					slot0.showTime = 0

					slot0:checkShow()
				end
			end

			if slot0._currentTargetData and not slot0.removeRoleFlag then
				slot1 = slot0._roleTf.anchoredPosition
				slot2 = slot50_0 * math.cos(slot0._moveAngle) * Time.deltaTime
				slot3 = slot50_0 * math.sin(slot0._moveAngle) * Time.deltaTime

				if slot0._roleDirectX == 1 and slot0._currentTargetPos.x < slot0._roleDirectX * slot2 + slot1.x then
					slot1.x = slot1.x + slot0._roleDirectX * slot2
					slot0._roleDirectX = nil
				elseif slot0._roleDirectX == -1 and slot0._roleDirectX * slot2 + slot1.x < slot0._currentTargetPos.x then
					slot1.x = slot1.x + slot0._roleDirectX * slot2
					slot0._roleDirectX = nil
				elseif slot0._roleDirectX then
					slot1.x = slot1.x + slot0._roleDirectX * slot2
				end

				if slot0._roleDirectY == 1 and slot0._currentTargetPos.y < slot0._roleDirectY * slot3 + slot1.y then
					slot1.y = slot1.y + slot0._roleDirectY * slot3
					slot0._roleDirectY = nil
				elseif slot0._roleDirectY == -1 and slot0._roleDirectY * slot3 + slot1.y < slot0._currentTargetPos.y then
					slot1.y = slot1.y + slot0._roleDirectY * slot3
					slot0._roleDirectY = nil
				elseif slot0._roleDirectY then
					slot1.y = slot1.y + slot0._roleDirectY * slot3
				end

				slot0._roleTf.anchoredPosition = slot1

				if slot0._roleDirectX == nil and slot0._roleDirectY == nil then
					slot0:setRoleNext()
				end
			end
		end,
		setRoleStatus = function (slot0, slot1)
			setActive(slot0._roleTf, true)

			if slot1 then
				slot0:setRoleAnimatorTrigger("change", true)
				slot0:setRoleAnimatorTrigger("hide", true)
				slot0:setRoleAnimatorTrigger("show")
			else
				slot0:setRoleAnimatorTrigger("change")
			end

			slot0._roleAnimator:SetInteger("directX", slot0._roleDirectX)
			slot0._roleAnimator:SetInteger("directY", slot0._roleDirectY)
		end,
		setRoleNext = function (slot0, slot1)
			local slot2, slot3, slot5
			if slot1 or not slot0._currentTargetData.finish then
				slot2 = nil

				if not slot1 then
					slot2 = slot0._currentData.name
					slot2 = slot0._currentData.name
					slot0._currentData = slot0._currentTargetData
				end

				slot3 = Clone(slot0._currentData.next)

				if slot2 then
					for slot7 = #slot3, 1, -1 do
						if slot3[slot7] == slot2 then
							table.remove(slot3, slot7)
						end
					end
				end

				if #slot3 == 0 then
					slot0:clear()

					return
				end

				slot0._currentTargetData = slot0._roleShowData[slot3[math.random(1, #slot3)]]
				slot5 = findTF(slot0._tf, slot0._currentData.name)
				slot6 = findTF(slot0._tf, slot0._currentTargetData.name)

				if slot0._currentTargetData and slot0._currentTargetData.switch_parent then
					setParent(slot0._roleTf, slot6)
				else
					setParent(slot0._roleTf, slot5)
				end

				slot0._roleTf.anchoredPosition = findTF(slot5, "rolePos").anchoredPosition
				slot0._currentTargetPos = findTF(slot0._tf, slot0._currentTargetData.name .. "/rolePos").anchoredPosition
				slot0._roleDirectX = slot0._roleTf.anchoredPosition.x < slot0._currentTargetPos.x and 1 or -1
				slot0._roleDirectY = slot0._roleTf.anchoredPosition.y < slot0._currentTargetPos.y and 1 or -1
				slot0._moveAngle = math.atan(math.abs(slot0._currentTargetPos.y - slot0._roleTf.anchoredPosition.y) / math.abs(slot0._currentTargetPos.x - slot0._roleTf.anchoredPosition.x))
				slot0.removeRoleFlag = false

				slot0:setRoleStatus(slot1)
			elseif slot0._currentTargetData.finish then
				slot0:clear()
			end
		end,
		checkShow = function (slot0)
			if slot0._active and not table.contains(slot46_0, slot37_0) then
				return
			end

			for slot4 = #slot46_0, 1, -1 do
				if slot46_0[slot4] == slot37_0 then
					table.remove(slot46_0, slot4)
				end
			end

			slot0._active = true
			slot0._currentData = slot0._roleShowStartData[math.random(1, #slot0._roleShowStartData)]

			slot0:setRoleNext(true)
		end,
		clear = function (slot0)
			slot0._currentTargetData = nil
			slot0._currentTargetPos = nil

			if not table.contains(slot46_0, slot37_0) then
				table.insert(slot46_0, slot37_0)
			end

			if isActive(slot0._roleTf) then
				slot0:setRoleAnimatorTrigger("hide")

				slot0.removeRoleFlag = true

				setActive(slot0._roleTf, false)
			end

			slot0.showTime = math.random() * (slot49_0[2] - slot49_0[1]) + slot49_0[1]
			slot0._active = false
		end,
		destroy = function (slot0)
		end
	}

	slot2:ctor()

	return slot2
end

slot53_0 = {
	"boot00",
	"boot01",
	"boot02"
}
slot54_0 = {
	"game00",
	"game01",
	"game02"
}
slot55_0 = {
	"tv00",
	"tv01",
	"tv02",
	"tv03",
	"tv04",
	"tv05",
	"tv06",
	"tv07",
	"tv08",
	"tv09",
	"tv10",
	"tv11",
	"tv12",
	"tv13",
	"tv14"
}
slot56_0 = {
	1,
	3
}

slot57_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			slot0_2._tf = slot0_1
			slot0_2._event = slot1_1
			slot0_2.loadedFlag = false
			slot0_2._tvTf = nil
			slot0_2._active = false
			slot0_2._tvAnimator = nil

			onButton(slot0_2._event, findTF(slot0_2._tf, "collider"), function ()
				if slot0_2.loadedFlag then
					return
				end

				slot0_2._active = not slot0_2._active

				slot0_2:updateUI()
			end, SFX_CANCEL)
		end,
		start = function (slot0_2)
			slot0_2._active = true

			slot0_2:updateUI()

			if not slot0_2.loadedFlag then
				LoadAnyAsync(slot36_0 .. "/" .. slot45_0, "", typeof(GameObject), function (slot0)
					if not slot0 then
						print("tv资源加载失败")

						return
					end

					if slot0_2.destroyFlag then
						Destroy(slot0)

						return
					end

					slot0_2.loadedFlag = true
					slot0_2._tvTf = tf(slot0)
					slot0_2._tvAnimator = GetComponent(findTF(slot0_2._tvTf, "anim"), typeof(Animator))

					GetComponent(findTF(slot0_2._tvTf, "anim"), typeof(DftAniEvent)):SetEndEvent(function ()
						slot0_2:onTvComplete()
					end)
					onButton(slot0_2._event, findTF(slot0_2._tvTf, "collider"), function ()
						slot0_2._active = not slot0_2._active

						slot0_2:updateUI()
					end)
					setParent(slot0_2._tvTf, findTF(slot0_2._tf, "posTv"))
					slot0_2:updateUI()
					slot0_2:setTvData()
				end)
			else
				slot0_2:setTvData()
			end
		end,
		setTvData = function (slot0)
			local slot1, slot2, slot3, slot4
			slot0.playIndex = 1
			slot0.playTvData = {}
			slot1 = math.random(slot56_0[1], slot56_0[2])
			slot2 = Clone(slot55_0)
			slot3 = Clone(slot53_0)
			slot4 = Clone(slot54_0)

			for slot8 = 1, slot1 do
				table.insert(slot0.playTvData, table.remove(slot2, math.random(1, #slot2)))
			end

			table.insert(slot0.playTvData, table.remove(slot3, math.random(1, #slot3)))
			table.insert(slot0.playTvData, table.remove(slot4, math.random(1, #slot4)))
			slot0._tvAnimator:Play(slot0.playTvData[slot0.playIndex], -1, 0)
		end,
		onTvComplete = function (slot0)
			if not slot0.playIndex and not slot0.playTvData and #slot0.playTvData == 0 then
				return
			end

			if slot0._tvAnimator then
				slot0.playIndex = slot0.playIndex + 1

				if slot0.playIndex > #slot0.playTvData then
					slot0.playIndex = #slot0.playTvData
				end

				slot0._tvAnimator:Play(slot0.playTvData[slot0.playIndex], -1, 0)
			end
		end,
		step = function (slot0)
			if slot0._tvAnimator and slot0._tvAnimator.speed == 0 then
				slot0._tvAnimator.speed = 1
			end
		end,
		pause = function (slot0)
			if slot0._tvAnimator then
				slot0._tvAnimator.speed = 0
			end
		end,
		updateUI = function (slot0)
			if slot0.loadedFlag then
				setActive(findTF(slot0._tf, "on"), false)
				setActive(findTF(slot0._tf, "off"), false)

				if not slot0.tvCanvas then
					slot0.tvCanvas = GetComponent(findTF(slot0._tvTf, "anim"), typeof(CanvasGroup))
				end

				slot0.tvCanvas.alpha = slot0._active and 1 or 0
			else
				setActive(findTF(slot0._tf, "on"), slot0._active)
				setActive(findTF(slot0._tf, "off"), not slot0._active)
			end
		end,
		destroy = function (slot0)
			slot0.destroyFlag = true
		end,
		clear = function (slot0)
		end
	}

	slot2:ctor()

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "HideSeekGameUI"
end

slot0_0.getBGM = function(slot0)
	return slot1_0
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
	if not slot0_1.uiCam then
		slot0_1.uiCam = GameObject.Find("UICamera"):GetComponent("Camera")
	end

	slot0_1:bind(slot12_0, function (slot0, slot1, slot2)
		slot0_1:addScore(slot1.score)
		slot0_1:showScore(slot1)
	end)
end

slot0_0.showScore = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = nil

	if #slot0_1.showScoresPool > 0 then
		slot2_1 = table.remove(slot0_1.showScoresPool, 1)
	else
		slot2_1 = tf(Instantiate(slot0_1.showScoreTpl))

		setParent(slot2_1, slot0_1.sceneFrontContainer)

		slot3 = GetComponent(findTF(slot2_1, "anim"), typeof(DftAniEvent))

		slot3:SetEndEvent(function ()
			for slot3 = #slot0_1.showScores, 1, -1 do
				if slot2_1 == slot0_1.showScores[slot3] then
					table.insert(slot0_1.showScoresPool, table.remove(slot0_1.showScores, slot3))
				end
			end
		end)
	end

	setText(findTF(slot2_1, "anim"), "+" .. tostring(slot1.score))

	slot2_1.anchoredPosition = slot0_1.sceneFrontContainer:InverseTransformPoint(slot0_1.uiCam:ScreenToWorldPoint(slot1.pos))

	setActive(slot2_1, false)
	setActive(slot2_1, true)
	table.insert(slot0_1.showScores, slot2_1)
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
	slot0_1.showScores = {}
	slot0_1.showScoresPool = {}
end

slot0_0.initUI = function(slot0_1)
	local slot2
	slot0_1.backSceneTf = findTF(slot0_1._tf, "scene_background")
	slot0_1.sceneContainer = findTF(slot0_1._tf, "sceneMask/sceneContainer")
	slot0_1.sceneFrontContainer = findTF(slot0_1._tf, "sceneMask/sceneContainer/scene_front")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.bg = findTF(slot0_1._tf, "bg")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))

	slot0_1.countDft:SetTriggerEvent(function ()
	end)
	slot0_1.countDft:SetEndEvent(function ()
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

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		setActive(slot0_1.settlementUI, false)
		slot0_1:openMenuUI()
	end, SFX_CANCEL)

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
			helps = pg.gametip.five_duomaomao.tip
		})
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:readyStart()
	end, SFX_CANCEL)

	slot2 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}

	for slot6 = 1, 7 do
		local slot7_1
		slot7_1 = tf(instantiate(slot2))
		slot7_1.name = "battleItem_" .. slot6

		setParent(slot7_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))
		LoadSpriteAsync("ui/minigameui/" .. slot4_0, "battleDesc" .. slot6, function (slot0)
			setImageSprite(findTF(slot7_1, "state_open/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_clear/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_current/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_closed/buttomDesc"), slot0, true)
		end)
		setActive(slot7_1, true)
		table.insert(slot0_1.battleItems, slot7_1)
	end

	if not slot0_1.handle and IsUnityEditor then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end
end

slot0_0.initGameUI = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")
	slot0_1.showScoreTpl = findTF(slot0_1.sceneFrontContainer, "score")

	setActive(slot0_1.showScoreTpl, false)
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
	slot0_1.sceneContainer.anchoredPosition = Vector2(0, 0)
	slot1 = GetOrAddComponent(slot0_1.sceneContainer, typeof(EventTriggerListener))
	slot2_1, slot3_1 = nil
	slot0_1.velocityXSmoothing = Vector2(0, 0)
	slot0_1.offsetPosition = slot0_1.sceneContainer.anchoredPosition

	slot1:AddBeginDragFunc(function (slot0, slot1)
		slot2_1 = slot1.position
		slot3_1 = slot0_1.sceneContainer.anchoredPosition
		slot0_1.velocityXSmoothing = Vector2(0, 0)
		slot0_1.offsetPosition = slot0_1.sceneContainer.anchoredPosition
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		slot0_1.offsetPosition.x = slot1.position.x - slot2_1.x + slot3_1.x
		slot0_1.offsetPosition.y = slot1.position.y - slot2_1.y + slot3_1.y
		slot0_1.offsetPosition.x = slot42_0[2] < slot0_1.offsetPosition.x and slot42_0[2] or slot0_1.offsetPosition.x
		slot0_1.offsetPosition.x = slot0_1.offsetPosition.x < slot42_0[1] and slot42_0[1] or slot0_1.offsetPosition.x
		slot0_1.offsetPosition.y = slot43_0[2] < slot0_1.offsetPosition.y and slot43_0[2] or slot0_1.offsetPosition.y
		slot0_1.offsetPosition.y = slot0_1.offsetPosition.y < slot43_0[1] and slot43_0[1] or slot0_1.offsetPosition.y
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
	end)
end

slot0_0.initController = function(slot0)
	slot0.furnitureCtrl = slot47_0(findTF(slot0.sceneContainer, "scene"), slot0)
	slot0.moveRoleCtrl = slot52_0(findTF(slot0.sceneContainer, "scene"), slot0)
	slot0.tvCtrl = slot57_0(findTF(slot0.sceneContainer, "scene/furniture_tv"), slot0)
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor and Input.GetKeyDown(KeyCode.S) then
		-- Nothing
	end
end

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0:getGameUsedTimes()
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
	setActive(findTF(slot0.sceneContainer, "scene_front"), false)
	setActive(findTF(slot0.sceneContainer, "scene_background"), false)
	setActive(findTF(slot0.sceneContainer, "scene"), false)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
	setActive(slot0.bg, true)
	slot0:updateMenuUI()
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneContainer, false)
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

slot0_0.gameStart = function(slot0)
	local slot4
	setActive(findTF(slot0.sceneContainer, "scene_front"), true)
	setActive(findTF(slot0.sceneContainer, "scene_background"), true)

	slot4 = "scene"

	setActive(findTF(slot0.sceneContainer, slot4), true)
	setActive(slot0.bg, false)

	slot0.sceneContainer.anchoredPosition = slot44_0
	slot0.offsetPosition = slot44_0

	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.nextPositionIndex = 2
	slot0.gameStepTime = 0
	slot0.heart = 3
	slot0.gameTime = slot5_0

	for slot4 = #slot0.showScores, 1, -1 do
		if not table.contains(slot0.showScoresPool, slot0.showScores[slot4]) then
			table.insert(slot0.showScoresPool, table.remove(slot0.showScores, slot4))
		end
	end

	for slot4 = #slot0.showScoresPool, 1, -1 do
		setActive(slot0.showScoresPool[slot4], false)
	end

	slot0:updateGameUI()
	slot0:timerStart()
	slot0:controllerStart()
end

slot0_0.controllerStart = function(slot0)
	if slot0.furnitureCtrl then
		slot0.furnitureCtrl:start()
	end

	if slot0.moveRoleCtrl then
		slot0.moveRoleCtrl:start()
	end

	if slot0.tvCtrl then
		slot0.tvCtrl:start()
	end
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
	slot0.gameTime = slot0.gameTime - Time.deltaTime

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime

	slot0:controllerStep()
	slot0:updateGameUI()

	if slot0.gameTime <= 0 then
		slot0:onGameOver()

		return
	end
end

slot0_0.controllerStep = function(slot0)
	if slot0.furnitureCtrl then
		slot0.furnitureCtrl:step()
	end

	if slot0.moveRoleCtrl then
		slot0.moveRoleCtrl:step()
	end

	if slot0.tvCtrl then
		slot0.tvCtrl:step()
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

		if slot0.tvCtrl then
			slot0.tvCtrl:pause()
		end
	end
end

slot0_0.updateGameUI = function(slot0)
	setText(slot0.scoreTf, slot0.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot0.gameTime))

	slot0.sceneContainer.anchoredPosition, slot0.velocityXSmoothing = Vector2.SmoothDamp(slot0.sceneContainer.anchoredPosition, slot0.offsetPosition, slot0.velocityXSmoothing, slot41_0)
end

slot0_0.addScore = function(slot0, slot1)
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

	slot0:destroyController()

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	Time.timeScale = 1
	slot0.timer = nil
end

slot0_0.destroyController = function(slot0)
	if slot0.furnitureCtrl then
		slot0.furnitureCtrl:destroy()
	end

	if slot0.moveRoleCtrl then
		slot0.moveRoleCtrl:destroy()
	end

	if slot0.tvCtrl then
		slot0.tvCtrl:destroy()
	end
end

return slot0_0
