local slot11, slot14, slot15, slot71, slot72, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot12_0, slot13_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot46_0, slot47_0, slot48_0, slot49_0, slot50_0, slot51_0, slot52_0, slot53_0, slot54_0, slot55_0, slot56_0, slot57_0, slot58_0, slot59_0, slot60_0, slot65_0, slot66_0, slot67_0, slot68_0, slot69_0, slot73_0, slot74_0, slot75_0, slot76_0, slot77_0, slot78_0
XANA = 4052370

slot0_0 = function()
	slot0 = 1 - (PlayerPrefs.GetInt("stage_scratch") or 0)

	PlayerPrefs.SetInt("stage_scratch", slot0)
	PlayerPrefs.Save()
	pg.TipsMgr.GetInstance():ShowTips(slot0 == 1 and "已开启战斗跳略" or "已关闭战斗跳略")
end

GodenFnger = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot1:GetIFF()
	slot4 = 0
	slot5 = {
		isMiss = false,
		isCri = false,
		isDamagePrevent = false
	}

	if slot3 == ys.Battle.BattleConfig.FRIENDLY_CODE then
		slot4 = math.min(slot4, 1)
	elseif slot3 == ys.Battle.BattleConfig.FOE_CODE then
		slot4 = math.max(slot4, 9999999)
		slot5.isCri = true
	end

	return slot4, slot5
end

slot1_0 = function(slot0)
	local slot1
	if pg.SdkMgr.GetInstance():CheckPretest() then
		slot1 = nil
		slot1 = (not IsUnityEditor or PathMgr.getAssetBundle("../localization.txt")) and Application.persistentDataPath .. "/localization.txt"

		if slot0 == "true" then
			System.IO.File.WriteAllText(slot1, "Localization = true\nLocalization_skin = true")
		end

		if slot0 == "false" then
			System.IO.File.WriteAllText(slot1, "Localization = false\nLocalization_skin = false")
		end
	end
end

SendCmdCommand.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()

	assert(slot2.cmd, "cmd should exist")

	if slot2.cmd == "local" then
		if slot2.arg1 == "debug" then
			DebugMgr.Inst:Active()
		elseif slot2.arg1 == "story" and pg.SdkMgr.GetInstance():CheckPretest() then
			slot3_1 = slot2.arg2

			if tonumber(slot3_1) then
				slot3_1 = pg.NewStoryMgr.GetInstance():StoryId2StoryName(tonumber(slot2.arg2))
			end

			if slot3_1 then
				slot4_1 = pg.NewStoryMgr.GetInstance()

				slot4_1:Play(slot3_1, function ()
				end, true)
			else
				pg.TipsMgr.GetInstance():ShowTips("不存在剧情")
			end
		elseif slot2.arg1 == "sdkexit" then
			SDKLogouted(99)
		elseif slot2.arg1 == "notification" then
			slot3_1 = pg.TimeMgr.GetInstance():GetServerTime() + 60
		elseif slot2.arg1 == "time" then
			print("server time: " .. pg.TimeMgr.GetInstance():GetServerTime())
		elseif slot2.arg1 == "act" then
			for slot7, slot8 in pairs(getProxy(ActivityProxy):getRawData()) do
				print(slot8.id)
			end
		elseif slot2.arg1 == "guide" then
			if Application.isEditor then
				if not slot2.arg2 or slot2.arg2 == "" then
					print(getProxy(PlayerProxy):getRawData().guideIndex)
				else
					slot0_1:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
						isNewVersion = false,
						index = tonumber(slot2.arg2)
					})
				end
			end
		elseif slot2.arg1 == "newguide" then
			if Application.isEditor then
				if not slot2.arg2 or slot2.arg2 == "" then
					print(getProxy(PlayerProxy):getRawData().newGuideIndex)
				else
					slot0_1:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
						isNewVersion = true,
						index = tonumber(slot2.arg2)
					})
				end
			end
		elseif slot2.arg1 == "clear" then
			if slot2.arg2 == "buffer" then
				PlayerPrefs.DeleteAll()
				PlayerPrefs.Save()
				Live2dConst.ClearPrefsCache()
			end
		elseif slot2.arg1 == "enemykill" then
			switch_chapter_skip_battle()
		elseif slot2.arg1 == "nb" then
			slot0_0()
		end

		return
	elseif slot2.cmd == "hxset" then
		slot1_0(slot2.arg1)

		return
	end

	slot3_1 = slot2.cmd
	slot4_1 = slot2.arg1
	slot5_1 = slot2.arg2
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11100, {
		cmd = slot2.cmd,
		arg1 = slot2.arg1,
		arg2 = slot2.arg2,
		arg3 = slot2.arg3,
		arg4 = slot2.arg4
	}, 11101, function (slot0)
		local slot1
		print("response: " .. slot0.msg)
		slot0_1:sendNotification(GAME.SEND_CMD_DONE, slot0.msg)

		if slot3_1 == "into" and string.find(slot0.msg, "Result:ok") then
			ys.Battle.BattleState.GenerateVertifyData()
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, {
				token = 99,
				mainFleetId = 1,
				prefabFleet = {},
				stageId = tonumber(slot4_1),
				system = SYSTEM_TEST,
				drops = {},
				cmdArgs = tonumber(slot5_1)
			})
		elseif slot3_1 == "kill" then
			slot1 = getProxy(PlayerProxy):getRawData()

			PlayerPrefs.DeleteKey("last_map" .. slot1.id)

			Map.lastMap = nil

			PlayerPrefs.DeleteKey("last_map_for_activity" .. slot1.id)

			Map.lastMapForActivity = nil
		elseif slot3_1 ~= "time" and slot3_1 == "nowtime" then
			-- Nothing
		end
	end)
end

slot2_0 = 7664
slot3_0 = 6465
slot4_0 = 35489
slot5_0 = 8
slot6_0 = 255
slot7_0 = 65535
slot8_0 = string.char
slot9_0 = bit.bxor
slot10_0 = bit.band
slot11 = bit.bor
slot12_0 = bit.rshift
slot13_0 = ipairs
slot14 = pairs

slot15 = function(slot0)
	local slot1, slot2, slot3
	slot1 = ""
	slot2 = slot4_0
	slot3 = nil

	for slot7, slot8 in slot13_0(slot0) do
		slot3 = slot8
		slot1 = slot1 .. slot8_0(slot10_0(slot9_0(slot3, slot10_0(slot12_0(slot2, slot5_0), slot6_0)), slot6_0))
		slot2 = slot10_0((slot3 + slot2) * slot2_0 + slot3_0, slot7_0)
	end

	return slot1
end

slot16_0 = slot15({
	218,
	170,
	75,
	139,
	13,
	211,
	172
})
slot17_0 = slot15({
	203,
	122,
	163,
	130,
	226,
	183,
	93,
	191,
	126,
	144,
	23
})
slot18_0 = slot15({
	249,
	31,
	175,
	51,
	100,
	47
})
slot19_0 = slot15({
	222,
	42,
	38,
	170,
	9
})
slot20_0 = slot15({
	254,
	110,
	49,
	40,
	191,
	96,
	168,
	219
})
slot21_0 = slot15({
	254,
	110,
	44,
	179,
	189,
	8,
	62,
	107
})
slot22_0 = slot15({
	250,
	238
})
slot23_0 = slot15({
	165,
	200,
	41,
	165,
	187,
	162,
	196,
	130,
	66,
	103,
	47,
	115
})
slot24_0 = slot15({
	165
})
slot25_0 = slot15({
	175,
	159,
	35,
	62,
	176,
	156,
	139,
	84,
	172
})
slot26_0 = slot15({
	183
})
slot27_0 = slot15({
	236,
	135,
	213,
	112,
	55
})
slot28_0 = slot15({
	246
})
slot29_0 = slot15({
	187
})
slot30_0 = slot15({
	186
})
slot31_0 = slot15({
	170
})
slot32_0 = slot15({
	166
})
slot33_0 = slot15({
	187,
	30,
	50,
	107,
	217
})
slot34_0 = slot15({
	254,
	120,
	250,
	13
})
slot35_0 = slot15({
	191
})
slot36_0 = slot15({
	252,
	160,
	196,
	0,
	43,
	47,
	140
})
slot37_0 = slot15({
	185,
	223,
	33
})
slot38_0 = slot15({
	201,
	161,
	143,
	240,
	129,
	201,
	162,
	22,
	215,
	64,
	10,
	232,
	77
})
slot39_0 = slot15({
	205,
	35,
	93,
	206,
	118,
	173,
	145,
	119,
	17,
	219,
	116
})
slot40_0 = slot15({
	250,
	236,
	101,
	220,
	90,
	213,
	226,
	18,
	175,
	9,
	180,
	152,
	10,
	118,
	58,
	211,
	239,
	18
})
slot41_0 = slot15({
	196,
	93,
	223
})
slot42_0 = slot15({
	237,
	105,
	25,
	45,
	195,
	87
})
slot43_0 = slot15({
	236,
	143,
	199,
	12
})
slot44_0 = slot15({
	204,
	65,
	6,
	109,
	140,
	56,
	181,
	69,
	110,
	213
})
slot45_0 = slot15({
	216,
	234,
	88,
	172,
	40,
	1,
	118,
	109,
	80,
	82,
	206,
	14
})
slot46_0 = slot15({
	198,
	17,
	41,
	55,
	47,
	18
})
slot47_0 = slot15({
	249,
	27,
	9,
	133,
	206
})
slot48_0, slot49_0, slot50_0, slot51_0, slot52_0, slot53_0, slot54_0, slot55_0, slot56_0, slot57_0, slot58_0, slot59_0, slot60_0 = nil

slot65_0 = function(slot0_1, slot1_1)
	return function ()
		slot60_0:Send(slot0_1, slot1_1)
	end
end

slot66_0 = function(slot0, slot1)
	slot57_0[slot41_0](slot0, slot58_0(slot1), slot58_0(slot29_0)):Start()
end

slot67_0 = function(slot0)
	local slot2
	slot2 = slot56_0[slot42_0](slot0, slot50_0)()

	if slot2 and #slot2 > 2 then
		return slot2
	end
end

slot68_0 = function(slot0)
	local slot1
	slot1 = slot56_0[slot43_0](slot0, slot51_0)

	if slot1 and slot1 > 0 then
		return true
	else
		return false
	end
end

slot69_0 = function(slot0)
	local slot1
	slot1 = slot56_0[slot43_0](slot0, slot52_0)

	if slot1 and slot1 > 0 then
		return false
	else
		return true
	end
end

(function ()
	slot54_0 = _G[slot16_0]
	slot55_0 = _G[slot17_0]
	slot56_0 = _G[slot18_0]
	slot57_0 = _G[slot19_0]
	slot58_0 = _G[slot20_0]
	slot59_0 = _G[slot21_0]
end)();
(function ()
	slot60_0 = _G[slot22_0][slot38_0][slot39_0]()
end)();
(function ()
	slot48_0 = slot23_0
	slot49_0 = slot55_0[slot40_0] .. slot24_0 .. slot48_0
end)();
(function ()
	slot50_0 = slot25_0
	slot51_0 = slot26_0
	slot52_0 = slot27_0
	slot53_0 = slot28_0
end)();
(function ()
	local slot0, slot1, slot2, slot4, slot5, slot7, slot8, slot9
	if slot54_0[slot44_0](slot49_0) then
		slot0 = slot54_0[slot45_0](slot49_0)
		slot1 = false
		slot2 = false

		for slot6 = 0, slot0[slot46_0] - 1 do
			slot7 = slot0[slot6]
			slot8 = slot67_0(slot7)
			slot9 = slot68_0(slot7)

			if not slot1 and slot8 then
				slot1 = true
			elseif slot1 and not slot8 and not slot9 then
				slot1 = false
				slot53_0 = slot53_0 .. slot28_0
			end

			if slot1 and slot9 and slot68_0(slot7) then
				if slot69_0(slot7) then
					slot53_0 = slot53_0 .. slot29_0
					slot2 = true
				else
					slot53_0 = slot53_0 .. slot30_0
				end
			end
		end

		slot53_0 = slot31_0

		for slot7, slot8 in ipairs(slot56_0[slot47_0](slot53_0, slot28_0)) do
			slot9 = slot58_0(slot8, 2)

			if slot9 then
				slot53_0 = slot53_0 .. slot9 .. slot32_0
			end
		end

		slot4 = slot58_0(slot33_0)
		slot5 = {
			[slot34_0] = slot58_0(slot35_0),
			[slot36_0] = slot59_0(slot53_0)
		}

		if slot2 then
			slot66_0(slot65_0(slot4, slot5), slot37_0)
		end
	end
end)()

slot71 = slot15({
	218,
	167,
	132,
	179,
	242,
	102,
	147,
	249,
	202,
	68,
	56
})
slot72 = slot15({
	249,
	14,
	148,
	169,
	101,
	101,
	12,
	53,
	230
})
slot73_0 = slot15({
	237,
	97,
	253,
	171,
	178,
	111,
	105,
	147
})
slot74_0 = slot15({
	217,
	197,
	79,
	54,
	240,
	0,
	77,
	251,
	43,
	244,
	56,
	28,
	171
})
slot75_0 = slot15({
	237,
	97,
	253,
	168,
	13,
	152,
	73,
	169,
	9,
	137,
	38
})
slot76_0 = slot15({
	187,
	25,
	89,
	156,
	226
})
slot77_0 = slot15({
	228,
	131,
	87
})
slot78_0 = _G[slot71][slot72]

_G[slot71][slot72] = function (slot0, slot1)
	local slot2, slot4
	slot78_0(slot0, slot1)

	slot2 = _G[slot73_0](_G[slot74_0])
	slot4 = slot58_0(slot76_0)

	slot66_0(slot65_0(slot4, {
		[slot77_0] = #slot2[slot75_0](slot2)
	}), 1)
end
