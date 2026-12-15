local slot0_0, slot1_0, slot2_0
slot0_0 = class("NenjuuMiniGameView", import("view.miniGame.BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "NenjuuMiniGameUI"
end

slot0_0.openUI = function(slot0_1, slot1)
	if slot0_1.status then
		setActive(slot0_1.rtTitlePage:Find(slot0_1.status), false)
	end

	if slot1 then
		setActive(slot0_1.rtTitlePage:Find(slot1), true)
	end

	slot0_1.status = slot1

	switch(slot1, {
		main = function ()
			slot0_1:updateMainUI()
		end,
		pause = function ()
			slot0_1.gameController:PauseGame()
		end,
		exit = function ()
			slot0_1.gameController:PauseGame()
		end,
		result = function ()
			local slot0, slot1, slot2, slot3, slot4
			slot0 = NenjuuGameConfig.ParsingElements(slot0_1:GetMGData():GetRuntimeData("elements") or {})
			slot1 = slot0_1.gameController.point
			slot2 = slot0.high
			slot3 = slot0_1.rtTitlePage:Find("result")

			setActive(slot3:Find("window/now/new"), slot2 < slot1)

			if slot2 <= slot1 then
				slot2 = slot1
				slot0.high = slot1
			end

			slot0.count = slot0.count + slot1

			slot0_1:SaveDataChange(slot0)
			setText(slot3:Find("window/high/Text"), slot2)
			setText(slot3:Find("window/now/Text"), slot1)

			slot4 = slot0_1:GetMGHubData()

			if slot0_1.stageIndex == slot4.usedtime + 1 and slot4.count > 0 then
				slot0_1:SendSuccess(0)
			end
		end
	})
end

slot0_0.updateMainUI = function(slot0)
	local slot3, slot4, slot5, slot6, slot7, slot12, slot13
	slot1 = slot0:GetMGHubData()
	slot2 = slot1:getConfig("reward_need")
	slot3 = slot1.usedtime
	slot4 = slot3 + slot1.count
	slot5 = math.min(slot1.usedtime + 1, slot4)
	slot6 = slot0.itemList.container
	slot7 = slot6.childCount

	for slot11 = 1, slot7 do
		slot12 = {}

		if slot11 <= slot3 then
			slot12.finish = true
		elseif slot11 > slot4 then
			slot12.lock = true
		end

		slot13 = slot6:GetChild(slot11 - 1)

		setActive(slot13:Find("finish"), slot12.finish)
		setActive(slot13:Find("lock"), slot12.lock)
		setToggleEnabled(slot13, slot11 <= slot5)
		triggerToggle(slot13, slot11 == slot5)
	end

	slot0:checkGet()
end

slot0_0.checkGet = function(slot0)
	local slot1
	slot1 = slot0:GetMGHubData()

	if slot1.ultimate == 0 then
		if slot1.usedtime < slot1:getConfig("reward_need") then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

slot0_0.initPageUI = function(slot0_1)
	local slot1, slot4, slot5, slot6, slot7, slot8, slot2_1, slot3_1
	slot1 = slot0_1._tf
	slot0_1.rtTitlePage = slot1:Find("TitlePage")
	slot1 = slot0_1.rtTitlePage
	slot1 = slot1:Find("main")

	onButton(slot0_1, slot1:Find("btn_back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot1:Find("btn_home"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_CANCEL)
	onButton(slot0_1, slot1:Find("btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip["2023spring_minigame_help"].tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("btn_opreation"), function ()
		setActive(slot0_1.rtLevel:Find("Opreation"), true)
		slot0_1:UpdateOpreationPage(1)
	end, SFX_PANEL)

	slot2_1 = slot0_1:GetMGData()
	slot2_1 = slot2_1:GetSimpleValue("story")

	onButton(slot0_1, slot1:Find("btn_start"), function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = checkExist(slot2_1, {
			slot0_1.stageIndex
		}, {
			1
		})

		if slot1_2 then
			table.insert(slot0, function (slot0)
				pg.NewStoryMgr.GetInstance():Play(slot1_2, slot0)
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:openReadyPage()
		end)
	end, SFX_PANEL)

	slot0_1.stageIndex = 0
	slot3_1 = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop
	slot4 = slot1:Find("side_panel/award/content")
	slot0_1.itemList = UIItemList.New(slot4, slot4:GetChild(0))
	slot5 = slot0_1.itemList

	slot5:make(function (slot0, slot1_2, slot2)
		local slot3
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2:Find("IconTpl")
			slot4_2 = {}
			slot4_2.type, slot4_2.id, slot4_2.count = unpack(slot3_1[slot1_2])

			updateDrop(slot3, slot4_2)
			onButton(slot0_1, slot3, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot4_2)
			end, SFX_PANEL)
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.stageIndex = slot1_2
				end
			end)
		end
	end)

	slot5 = slot0_1.itemList

	slot5:align(#slot3_1)

	slot5 = slot0_1.rtTitlePage
	slot5 = slot5:Find("countdown")
	slot6 = slot5:Find("bg/Image")
	slot6 = slot6:GetComponent(typeof(DftAniEvent))

	slot6:SetEndEvent(function ()
		slot0_1:openUI()
		slot0_1.gameController:StartGame()
	end)

	slot6 = slot0_1.rtTitlePage
	slot6 = slot6:Find("pause")

	onButton(slot0_1, slot6:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1.gameController:ResumeGame()
	end, SFX_CONFIRM)

	slot7 = slot0_1.rtTitlePage
	slot7 = slot7:Find("exit")

	onButton(slot0_1, slot7:Find("window/btn_cancel"), function ()
		slot0_1:openUI()
		slot0_1.gameController:ResumeGame()
	end, SFX_CANCEL)
	onButton(slot0_1, slot7:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1.gameController:EndGame()
	end, SFX_CONFIRM)

	slot8 = slot0_1.rtTitlePage
	slot8 = slot8:Find("result")

	onButton(slot0_1, slot8:Find("window/btn_finish"), function ()
		slot0_1:openUI("main")
	end, SFX_CONFIRM)
end

slot0_0.initLeveUI = function(slot0)
	local slot1_1
	slot1_1 = slot0._tf
	slot0.rtLevel = slot1_1:Find("LevelPage")
	slot1_1 = slot0.rtLevel
	slot1_1 = slot1_1:Find("Opreation")

	onButton(slot0, slot1_1:Find("btn_back"), function ()
		setActive(slot1_1, false)
	end, SFX_CANCEL)
end

slot1_0 = {
	bomb = {
		"2023spring_minigame_item_firecracker"
	},
	lantern = {
		"2023spring_minigame_item_lantern"
	},
	ice = {
		"2023spring_minigame_skill_icewall",
		"2023spring_minigame_skill_icewall_up"
	},
	flash = {
		"2023spring_minigame_skill_flash",
		"2023spring_minigame_skill_flash_up"
	},
	rush = {
		"2023spring_minigame_skill_sprint",
		"2023spring_minigame_skill_sprint_up"
	},
	blessing = {
		"2023spring_minigame_bless_speed",
		"2023spring_minigame_bless_speed_up"
	},
	decoy = {
		"2023spring_minigame_bless_substitute",
		"2023spring_minigame_bless_substitute_up"
	}
}

slot0_0.UpdateOpreationPage = function(slot0_1, slot1_1)
	local slot6, slot2_1, slot3_1, slot5_1, slot11_1, slot7_1
	slot2_1 = slot0_1.rtLevel:Find("Opreation")
	slot3_1 = NenjuuGameConfig.ParsingElements(slot0_1:GetMGData():GetRuntimeData("elements") or {})

	setText(slot2_1:Find("point/Text"), slot3_1.count)

	slot5_1 = nil
	slot6 = slot2_1:Find("main/view/content")
	slot11_1 = "tpl"
	slot7_1 = UIItemList.New(slot6, slot6:Find(slot11_1))

	slot7_1:make(function (slot0, slot1, slot2)
		local slot4, slot6, slot11
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot5_1[slot1]

			setActive(slot2:Find("empty"), not slot3_2)
			setActive(slot2:Find("info"), slot3_2)

			if slot3_2 then
				local slot5_2
				slot4 = slot2:Find("info")

				eachChild(slot4:Find("icon"), function (slot0)
					setActive(slot0, slot0.name == slot3_2)
				end)

				slot5_2 = string.split(i18n(slot1_0[slot3_2][1]), "|")

				setText(slot4:Find("name/Text"), slot5_2[1])
				setText(slot4:Find("desc"), slot5_2[2])
				setActive(slot4:Find("level"), slot1_0[slot3_2][2])

				if slot1_0[slot3_2][2] then
					slot6 = string.split(i18n(slot1_0[slot3_2][2]), "|")

					for slot10 = 1, 3 do
						slot11 = slot4:Find("level/" .. slot10)

						setActive(slot11, slot6[slot10])

						if slot6[slot10] then
							setTextColor(slot11:Find("Text"), Color.NewHex(slot3_1.level[slot3_2] < slot10 and "8D90AFFF" or "535885FF"))
							changeToScrollText(slot11:Find("info"), setColorStr(slot6[slot10], slot3_1.level[slot3_2] < slot10 and "#8D90AFFF" or "#535885FF"))
						end
					end
				end

				eachChild(slot4:Find("status"), function (slot0)
					setActive(slot0, false)
				end)
				onButton(slot0_1, slot4:Find("status/btn_equip"), function ()
					slot3_1.item = slot3_2

					slot0_1:SaveDataChange(slot3_1)
					slot0_1:UpdateOpreationPage(slot1_1)
				end, SFX_CONFIRM)
				onButton(slot0_1, slot4:Find("status/btn_unlock"), function ()
					slot3_1.count = slot3_1.count - NenjuuGameConfig.SKILL_LEVEL_CONFIG[slot3_2].cost[slot3_1.level[slot3_2] + 1]
					slot3_1.level[slot3_2] = slot3_1.level[slot3_2] + 1

					if slot3_1.level[slot3_2] > 1 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("2023spring_minigame_tip7", slot5_2[1]))
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("2023spring_minigame_tip6", slot5_2[1]))
					end

					slot0_1:SaveDataChange(slot3_1)
					slot0_1:UpdateOpreationPage(slot1_1)
				end, SFX_CONFIRM)

				if slot3_1.level[slot3_2] < #NenjuuGameConfig.SKILL_LEVEL_CONFIG[slot3_2].cost then
					slot6 = NenjuuGameConfig.SKILL_LEVEL_CONFIG[slot3_2].cost[slot3_1.level[slot3_2] + 1]

					if slot3_1.count < slot6 then
						setText(slot4:Find("status/btn_lock/point"), slot6)
						setText(slot4:Find("status/btn_lock/Text"), i18n("2023spring_minigame_tip3"))
						setActive(slot4:Find("status/btn_lock"), true)
					else
						setText(slot4:Find("status/btn_unlock/point"), slot6)
						setText(slot4:Find("status/btn_unlock/Text"), i18n("2023spring_minigame_tip3"))
						setActive(slot4:Find("status/btn_unlock"), true)
					end
				elseif slot3_2 == "bomb" or slot3_2 == "lantern" then
					setText(slot4:Find("status/btn_equip/Text"), i18n("2023spring_minigame_tip1"))
					setActive(slot4:Find("status/btn_equip"), slot3_1.item ~= slot3_2)
					setText(slot4:Find("status/btn_in/Text"), i18n("2023spring_minigame_tip2"))
					setActive(slot4:Find("status/btn_in"), slot3_1.item == slot3_2)
				else
					setActive(slot4:Find("status/unlock"), true)
				end
			end
		end
	end)

	for slot11_1, slot12_1 in ipairs({
		{
			"bomb",
			"lantern"
		},
		{
			"ice",
			"flash",
			"rush"
		},
		{
			"blessing",
			"decoy"
		}
	}) do
		onToggle(slot0_1, slot2_1:Find("toggles/" .. slot11_1), function (slot0)
			slot1_1 = slot11_1
			slot5_1 = slot12_1

			slot7_1:align(4)
			setActive(slot2_1:Find("main/tip"), slot11_1 == 1)
		end, SFX_PANEL)
	end

	triggerToggle(slot2_1:Find("toggles/" .. slot1_1), true)
end

slot2_0 = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(NenjuuGameConfig.ABILITY_LIST) do
		if slot0[slot7] then
			slot1 = slot1 + slot2[slot7]
		end
	end

	return slot1
end

slot0_0.openReadyPage = function(slot0_1)
	local slot1, slot3, slot5, slot2_1, slot4_1
	slot1 = NenjuuGameConfig.ParsingElements(slot0_1:GetMGData():GetRuntimeData("elements") or {})
	slot2_1 = NenjuuGameConfig.GetStageConfig("Spring23Level_" .. slot0_1.stageIndex)

	if not slot0_1.abilityCache[slot0_1.stageIndex] then
		slot0_1.abilityCache[slot0_1.stageIndex] = setmetatable({}, {
			__index = slot2_1.ability_config
		})
	end

	slot4_1 = slot0_1.rtLevel

	setActive(slot4_1:Find("Ready"), true)

	slot5 = slot0_1.rtLevel

	onButton(slot0_1, slot5:Find("Ready/bg"), function ()
		setActive(slot0_1.rtLevel:Find("Ready"), false)
	end, SFX_CANCEL)

	slot3 = slot0_1.rtLevel
	slot3 = slot3:Find("Ready/main")

	eachChild(slot3:Find("title"), function (slot0)
		setActive(slot0, slot0.name == tostring(slot0_1.stageIndex))
	end)
	setText(slot3:Find("rate/Image/Text"), slot2_0(slot0_1.abilityCache[slot0_1.stageIndex], slot2_1.base_rate, slot2_1.ability_rate))
	setText(slot3:Find("high/Image/Text"), slot1["stage_" .. slot0_1.stageIndex])
	setText(slot3:Find("ability_text/Text"), i18n("2023spring_minigame_tip5"))

	slot4_1 = underscore.filter(NenjuuGameConfig.ABILITY_LIST, function (slot0)
		return slot0_1.abilityCache[slot0_1.stageIndex][slot0]
	end)
	slot5 = UIItemList.New(slot3:Find("abilitys"), slot3:Find("abilitys/tpl"))

	slot5:make(function (slot0, slot1_2, slot2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("empty"), not slot4_1[slot1_2])
			setActive(slot2:Find("enable"), slot4_1[slot1_2])

			if slot4_1[slot1_2] then
				eachChild(slot2:Find("enable"), function (slot0)
					setActive(slot0, slot0.name == slot4_1[slot1_2])
				end)
			end
		end
	end)
	slot5:align(#NenjuuGameConfig.ABILITY_LIST)
	onButton(slot0_1, slot3:Find("btn_rate"), function ()
		setActive(slot0_1.rtLevel:Find("Ready"), false)
		slot0_1:openRatePage()
	end, SFX_PANEL)
	onButton(slot0_1, slot3:Find("btn_continue"), function ()
		setActive(slot0_1.rtLevel:Find("Ready"), false)
		slot0_1.gameController:ResetGame()
		slot0_1.gameController:ReadyGame({
			index = slot0_1.stageIndex,
			FuShun = NenjuuGameConfig.ParsingElements(slot0_1:GetMGData():GetRuntimeData("elements") or {}),
			Nenjuu = slot0_1.abilityCache[slot0_1.stageIndex],
			rate = slot2_0(slot0_1.abilityCache[slot0_1.stageIndex], slot2_1.base_rate, slot2_1.ability_rate)
		})
		slot0_1:openUI("countdown")
	end, SFX_CONFIRM)
end

slot0_0.openRatePage = function(slot0_1)
	local slot1, slot6, slot7, slot2_1, slot3_1, slot4_1, slot5_1
	slot1 = NenjuuGameConfig.ParsingElements(slot0_1:GetMGData():GetRuntimeData("elements") or {})
	slot2_1 = NenjuuGameConfig.GetStageConfig("Spring23Level_" .. slot0_1.stageIndex)

	if not slot0_1.abilityCache[slot0_1.stageIndex] then
		slot0_1.abilityCache[slot0_1.stageIndex] = setmetatable({}, {
			__index = slot2_1.ability_config
		})
	end

	setActive(slot0_1.rtLevel:Find("Rate"), true)
	onButton(slot0_1, slot0_1.rtLevel:Find("Rate/bg"), function ()
		setActive(slot0_1.rtLevel:Find("Rate"), false)
		slot0_1:openReadyPage()
	end, SFX_CANCEL)

	slot3_1 = slot0_1.rtLevel:Find("Rate/main/panel")
	slot4_1 = slot2_0(slot0_1.abilityCache[slot0_1.stageIndex], slot2_1.base_rate, slot2_1.ability_rate)

	setText(slot3_1:Find("info/rate/Text"), slot4_1)

	slot5_1 = underscore.filter(NenjuuGameConfig.ABILITY_LIST, function (slot0)
		return slot0_1.abilityCache[slot0_1.stageIndex][slot0] ~= nil
	end)
	slot6 = slot3_1:Find("view/content")
	slot7 = UIItemList.New(slot6, slot6:Find("tpl"))

	slot7:make(function (slot0, slot1, slot2)
		local slot4, slot5
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot5_1[slot1]

			setActive(slot2:Find("empty"), not slot3_2)
			setActive(slot2:Find("enable"), slot3_2)

			if slot3_2 then
				slot4 = slot2:Find("enable")

				eachChild(slot4:Find("icon"), function (slot0)
					setActive(slot0, slot0.name == slot3_2)
				end)

				slot5 = string.split(i18n("2023spring_minigame_nenjuu_skill" .. table.indexof(NenjuuGameConfig.ABILITY_LIST, slot3_2)), "|")

				setText(slot4:Find("name/Text"), slot5[1])
				setText(slot4:Find("desc"), slot5[2])
				onToggle(slot0_1, slot4:Find("toggle"), function (slot0)
					local slot1
					slot0_1.abilityCache[slot0_1.stageIndex][slot3_2] = slot0
					slot1 = slot2_0(slot0_1.abilityCache[slot0_1.stageIndex], slot2_1.base_rate, slot2_1.ability_rate) - slot4_1

					setText(slot3_1:Find("info/delta"), (slot1 < 0 and "" or "+") .. slot1)
				end)
				triggerToggle(slot4:Find("toggle"), slot0_1.abilityCache[slot0_1.stageIndex][slot3_2])
			end
		end
	end)
	slot7:align(math.min(#slot5_1 + 1, #NenjuuGameConfig.ABILITY_LIST))
end

slot0_0.initControllerUI = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot1 = slot1:Find("Controller/top")

	onButton(slot0_1, slot1:Find("btn_back"), function ()
		slot0_1:openUI("exit")
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("btn_pause"), function ()
		slot0_1:openUI("pause")
	end)
end

slot0_0.SaveDataChange = function(slot0, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, slot1.high)
	table.insert(slot2, slot1.count)
	table.insert(slot2, slot1.item and table.indexof(NenjuuGameConfig.ITEM_LIST, slot1.item) or 0)

	for slot6 = 1, 7 do
		table.insert(slot2, slot1["stage_" .. slot6])
	end

	for slot6, slot7 in ipairs({
		"bomb",
		"lantern",
		"ice",
		"flash",
		"rush",
		"blessing",
		"decoy"
	}) do
		table.insert(slot2, slot1.level[slot7])
	end

	slot0:StoreDataToServer(slot2)
end

slot0_0.didEnter = function(slot0)
	slot0:initPageUI()
	slot0:initLeveUI()
	slot0:initControllerUI()

	slot0.abilityCache = {}
	slot0.gameController = NenjuuGameController.New(slot0, slot0._tf)

	slot0:openUI("main")
end

slot0_0.onBackPressed = function(slot0_1)
	switch(slot0_1.status, {
		main = function ()
			if isActive(slot0_1.rtLevel:Find("Opreation")) then
				triggerButton(slot0_1.rtLevel:Find("Opreation/btn_back"))

				return
			end

			if isActive(slot0_1.rtLevel:Find("Ready")) then
				triggerButton(slot0_1.rtLevel:Find("Ready/bg"))

				return
			end

			if isActive(slot0_1.rtLevel:Find("Rate")) then
				triggerButton(slot0_1.rtLevel:Find("Rate/bg"))

				return
			end

			slot0_0.super.onBackPressed(slot0_1)
		end,
		countdown = function ()
		end,
		pause = function ()
			slot0_1:openUI()
			slot0_1.gameController:ResumeGame()
		end,
		exit = function ()
			slot0_1:openUI()
			slot0_1.gameController:ResumeGame()
		end,
		result = function ()
		end
	}, function ()
		assert(slot0_1.gameController.isStart)
		slot0_1:openUI("pause")
	end)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
