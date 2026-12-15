local slot9, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0
slot0_0 = class("ShipWordHelper")
slot1_0 = pg.ship_skin_template
slot2_0 = pg.ship_skin_words
slot3_0 = pg.ship_skin_words_extra
slot4_0 = pg.character_voice
slot5_0 = pg.voice_actor_CN
slot0_0.WORD_TYPE_MAIN = "main"
slot0_0.WORD_TYPE_SKILL = "skill"
slot0_0.WORD_TYPE_UNLOCK = "unlock"
slot0_0.WORD_TYPE_PROFILE = "profile"
slot0_0.WORD_TYPE_DROP = "drop_descrip"
slot0_0.WORD_TYPE_MVP = "win_mvp"
slot0_0.WORD_TYPE_LOSE = "lose"
slot0_0.WORD_TYPE_UPGRADE = "upgrade"
slot0_0.CV_KEY_REPALCE = 0
slot0_0.CV_KEY_BAN = -1
slot0_0.CV_KEY_BAN_NEW = -2
slot0_0.CVBattleKey = {
	hp = "hp",
	link2 = "link2",
	link4 = "link4",
	link5 = "link5",
	link7 = "link7",
	link3 = "link3",
	link6 = "link6",
	skill = "skill",
	link1 = "link1",
	lose = "lose",
	warcry = "warcry",
	mvp = "mvp"
}
slot0_0.CVGiftKey = {
	gift_prefer = "gift_prefer",
	present_like = "present_like"
}
slot6_0 = false

slot7_0 = function(...)
	if slot6_0 and IsUnityEditor then
		print(...)
	end
end

slot8_0 = function(slot0)
	if not slot0 or slot0 == "" or slot0 == "nil" then
		return true
	end
end

slot9 = function(slot0)
	return slot3_0[slot0] ~= nil
end

slot10_0 = function(slot0)
	return slot2_0[slot0] ~= nil
end

slot11_0 = function(slot0)
	return ShipGroup.getDefaultSkin(slot1_0[slot0].ship_group).id
end

slot12_0 = function(slot0, slot1)
	local slot2
	slot0 = slot0 or ""

	if type(slot0) == "table" then
		return slot0
	else
		slot2 = string.split(slot0, "|")
		slot1[1] = slot1[1] or math.random(#slot2)

		return slot2[slot1[1]]
	end
end

slot13_0 = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8
	slot4 = slot11_0(slot0)
	slot5 = slot10_0(slot0)
	slot5 = slot5 and slot0 or slot4
	slot6 = slot2_0[slot5]

	if not slot2_0[slot5] then
		return nil
	end

	slot7 = slot5 == slot4

	if slot7 and slot0 ~= slot4 and slot3 then
		slot3[1] = true
	end

	slot8 = slot12_0(slot6[slot1], slot2)

	if not slot7 and (type(slot8) == "table" and #slot8 == 0 or slot8_0(slot8)) then
		if slot3 then
			slot3[1] = true
		end

		slot6 = slot2_0[slot4]
	end

	return slot6
end

slot14_0 = function(slot0, slot1, slot2)
	local slot3, slot10
	slot1 = slot1 or 0
	slot3 = nil

	for slot7, slot8 in ipairs(slot0) do
		slot10 = slot8[2]

		if slot8[1] <= slot1 then
			slot3 = slot8

			break
		end
	end

	if slot3 then
		return slot12_0(slot3[2], slot2), slot3[1]
	end
end

slot15_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8
	slot5 = slot11_0(slot0)
	slot6 = slot10_0(slot0)
	slot6 = slot6 and slot0 or slot5
	slot7 = slot3_0[slot6]

	if not slot7 then
		return nil
	end

	slot8 = slot7[slot1]

	if slot6 == slot5 and slot0 ~= slot5 and slot4 then
		slot4[1] = true
	end

	if slot8_0(slot8) then
		return nil
	end

	return slot14_0(slot8, slot3, slot2)
end

slot16_0 = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = pg.ship_skin_words[slot0_1]
	slot2 = slot1_0[slot0_1].ship_group
	slot3 = PlayerPrefs.GetInt(CV_LANGUAGE_KEY .. slot2)

	if slot3 == 2 and underscore.any(getGameset("profile_cvchange_button_block")[2], function (slot0)
		return slot0_1 == slot0
	end) then
		PlayerPrefs.SetInt(CV_LANGUAGE_KEY .. slot2, 1)
		PlayerPrefs.Save()

		slot3 = 1
	end

	return slot3
end

slot0_0.GetLanguageSetting = function(slot0)
	return slot16_0(slot0)
end

slot17_0 = function(slot0, slot1, slot2)
	slot3 = "event:/cv/" .. slot1 .. "/" .. slot0

	if slot2 then
		slot3 = slot3 .. "_" .. slot2
	end

	return slot3
end

slot18_0 = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot2_0[slot1]

	if not slot2 then
		return -1
	end

	slot3 = function(slot0)
		return slot0_1 == 2 and slot0.voice_key_2 >= 0 and slot0.voice_key_2 or slot0.voice_key
	end

	slot4 = slot3(slot2)

	if slot4 == 0 or slot4 == -2 then
		slot4 = slot3(slot2_0[slot11_0(slot1)])
	end

	return slot4
end

slot19_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot14
	if slot0 then
		slot5, slot6 = nil
		slot7 = slot16_0(slot1)
		slot8 = slot7 == 2 and slot0.voice_key_2
		slot8 = slot8 or slot0.voice_key
		slot9 = slot2 == slot0_0.WORD_TYPE_MAIN
		slot11 = slot4_0[slot9 and slot2 .. slot3[1] or slot2]
		slot12 = slot11 and slot11.resource_key

		if not slot12 and slot9 then
			slot12 = slot2 .. "_" .. slot3[1]
		end

		if slot8 ~= slot0_0.CV_KEY_BAN and slot12 then
			slot5 = slot18_0(slot7, slot1)
			slot13 = nil

			if slot4 and slot8 == slot0_0.CV_KEY_REPALCE then
				slot14 = slot1_0[slot1].group_index

				if slot14 ~= 0 then
					slot13 = slot14
				end
			end

			slot6 = slot17_0(slot12, slot5, slot13)
		end

		return slot5, slot6
	end
end

slot20_0 = function(slot0, slot1, slot2)
	local slot5
	slot5 = slot0_0.CV_KEY_BAN_NEW

	return slot0_0.ExistDifferentWord(slot0, slot1, slot2) and slot2_0[slot0].voice_key == slot5
end

slot21_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot10, slot11
	slot1 = slot1 or -1
	slot2 = slot3_0[slot0]

	if not slot2 or not slot2.main_extra or slot2.main_extra == "" or type(slot2.main_extra) == "table" and #slot2.main_extra == 0 then
		return nil
	end

	slot3 = nil
	slot4 = {}

	for slot8, slot9 in ipairs(slot2.main_extra) do
		slot10 = slot9[1]
		slot11 = slot9[2]

		if slot10 <= slot1 then
			slot3 = slot3 and slot3 .. "|" .. slot11 or slot11

			for slot16, slot17 in ipairs(string.split(slot11, "|")) do
				slot4[slot17] = slot10
			end
		end
	end

	return slot3, slot4
end

slot0_0.GetWordAndCV = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14
	slot5, slot6, slot7 = nil
	slot8 = {
		false
	}
	slot9 = {
		slot2
	}
	slot10, slot11 = slot15_0(slot0, slot1, slot9, slot4, slot8)

	if not slot8_0(slot10) then
		slot5 = slot10
		slot6 = slot13_0(slot0, slot1, slot9)
	else
		slot9 = {
			slot2
		}
		slot8 = {
			false
		}
		slot6 = slot13_0(slot0, slot1, slot9, slot8)

		if slot0_0.WORD_TYPE_MAIN == slot1 then
			slot12 = nil
			slot13 = {}
			slot12, slot13 = slot21_0(slot0, slot4)

			if slot12 then
				slot9 = {
					slot2
				}
			end

			slot14 = nil

			if slot12 and slot6 and slot6[slot1] then
				slot14 = slot6[slot1] .. "|" .. slot12
			elseif slot12 and (not slot6 or not slot6[slot1]) then
				slot14 = slot12
			elseif not slot12 and slot6 and slot6[slot1] then
				slot14 = slot6[slot1]
			end

			slot5 = slot12_0(slot14, slot9)
			slot7 = slot13 and slot13[slot5]
		elseif slot6 then
			slot5 = slot12_0(slot6[slot1], slot9)
		end
	end

	slot12, slot13 = nil

	if not slot20_0(slot0, slot1, slot2) then
		slot12, slot13 = slot19_0(slot6, slot0, slot1, slot9, not slot8[1])

		if slot13 and not slot8_0(slot10) and slot11 then
			slot13 = slot13 .. "_ex" .. slot11
		elseif slot13 and slot7 then
			slot13 = slot13 .. "_ex" .. slot7
		end
	end

	if type(slot5) ~= "table" then
		if slot5 and slot3 then
			slot5 = SwitchSpecialChar(slot5, true)
		end

		slot5 = slot5 and HXSet.hxLan(slot5)
	end

	slot7_0("cv:", slot13, "cvkey:", slot12, "word:", slot5)

	return slot12, slot13, slot5
end

slot0_0.RawGetWord = function(slot0, slot1)
	return slot2_0[slot0][slot1]
end

slot0_0.RawGetCVKey = function(slot0)
	return slot18_0(slot16_0(slot0), slot0)
end

slot0_0.GetDefaultSkin = function(slot0)
	return slot11_0(slot0)
end

slot0_0.GetMainSceneWordCnt = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot2_0[slot0]

	if not slot2 or not slot2[slot0_0.WORD_TYPE_MAIN] or slot2[slot0_0.WORD_TYPE_MAIN] == "" then
		slot2 = slot2_0[slot11_0(slot0)]
	end

	slot3 = 0

	if slot2 and slot2[slot0_0.WORD_TYPE_MAIN] and slot2[slot0_0.WORD_TYPE_MAIN] ~= "" then
		slot3 = #string.split(slot2[slot0_0.WORD_TYPE_MAIN], "|")
	end

	slot4, slot5 = slot21_0(slot0, slot1)

	if slot4 then
		slot3 = slot3 + table.getCount(slot5)
	end

	return slot3
end

slot0_0.GetL2dCvCalibrate = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1_0[slot0]

	if not slot3 then
		return 0
	end

	if type(slot3.l2d_voice_calibrate) == "table" and slot3.l2d_voice_calibrate.use_event then
		return -1
	end

	if slot1 == slot0_0.WORD_TYPE_MAIN then
		slot1 = slot1 .. "_" .. slot2
	end

	return slot3.l2d_voice_calibrate[slot1]
end

slot0_0.GetL2dSoundEffect = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1_0[slot0]

	if not slot3 then
		return 0
	end

	if slot1 == slot0_0.WORD_TYPE_MAIN then
		slot1 = slot1 .. "_" .. slot2
	end

	return slot3.l2d_se[slot1]
end

slot0_0.ExistVoiceKey = function(slot0)
	local slot1
	slot1 = slot2_0[slot0]

	return slot1 and slot1.voice_key ~= slot0_0.CV_KEY_BAN
end

slot0_0.GetCVAuthor = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot1_0[slot0]
	slot3 = slot16_0(slot0) == 2 and slot1.voice_actor_2
	slot3 = slot3 or slot1.voice_actor
	slot4 = ""

	return slot3 == slot0_0.CV_KEY_BAN and "-" or slot5_0[slot3].actor_name
end

slot0_0.GetCVList = function()
	local slot0, slot6
	slot0 = {}

	for slot4, slot5 in ipairs(pg.character_voice.all) do
		slot6 = pg.character_voice[slot5]

		if not pg.AssistantInfo.isDisableSpecialClick(slot6.key) and slot6.unlock_condition[1] >= 0 then
			slot0[#slot0 + 1] = setmetatable({}, {
				__index = slot6
			})
		end
	end

	return slot0
end

slot0_0.ExistDifferentWord = function(slot0, slot1, slot2)
	local slot4, slot5
	if slot11_0(slot0) == slot0 then
		return false
	end

	slot4 = slot2_0[slot0]
	slot5 = nil
	slot5 = (not string.find(slot1, "main") or string.split(slot4[slot0_0.WORD_TYPE_MAIN], "|")[slot2]) and slot4[slot1]

	return slot5 and slot5 ~= "" and slot5 ~= "nil"
end

slot0_0.ExistDifferentExWord = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = slot11_0(slot0)

	if slot0 == slot4 then
		return false
	end

	slot5 = slot1

	if string.find(slot1, "main") then
		slot5 = slot0_0.WORD_TYPE_MAIN
	end

	slot6 = slot15_0(slot0, slot5, {
		slot2
	}, slot3)
	slot7 = slot15_0(slot4, slot5, {
		slot2
	}, slot3)

	return not slot8_0(slot6) and slot6 ~= slot7
end

slot0_0.ExistDifferentMainExWord = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot4 = slot11_0(slot0)

	if slot0 == slot4 then
		return false
	end

	slot5, slot6, slot7 = slot0_0.GetWordAndCV(slot0, slot1, slot2, nil, slot3)
	slot8, slot9, slot10 = slot0_0.GetWordAndCV(slot4, slot1, slot2, nil, slot3)

	return not slot8_0(slot7) and slot7 ~= slot10
end

slot0_0.ExistExCv = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4, slot5 = slot15_0(slot0, slot1, {
		slot2
	}, slot3)

	if slot4 then
		return HXSet.hxLan(slot4), slot5
	end
end

slot0_0.GetCvDataForShip = function(slot0, slot1)
	local slot2, slot3, slot4, slot8
	if slot1 == "" then
		return nil
	end

	slot2 = slot0:getSkinId()
	slot3 = slot0:getCVIntimacy()
	slot4 = string.split(slot1, "_")
	slot5, slot6, slot7, slot8, slot9, slot10 = nil

	if slot4[1] == "main" then
		slot5, slot7, slot6 = ShipWordHelper.GetWordAndCV(slot2, slot4[1], tonumber(slot4[2]), nil, slot3)
		slot8 = ShipWordHelper.GetL2dCvCalibrate(slot2, slot4[1], tonumber(slot4[2]))
		slot9 = ShipWordHelper.GetL2dSoundEffect(slot2, slot4[1], tonumber(slot4[2]))
	else
		slot5, slot7, slot6 = ShipWordHelper.GetWordAndCV(slot2, slot1, nil, nil, slot3)
		slot8 = ShipWordHelper.GetL2dCvCalibrate(slot2, slot1)
		slot9 = ShipWordHelper.GetL2dSoundEffect(slot2, slot1)
	end

	return slot5, slot7, slot6, slot8, slot9, slot8 == -1
end

slot0_0.GetShipWord = function(slot0, slot1, slot2, slot3)
	return slot12_0(slot2_0[slot0][slot1], slot2)
end

return slot0_0
