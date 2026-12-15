local slot0_0
slot0_0 = class("MiniGameTemplateView", import("view.miniGame.BaseMiniGameView"))
slot0_0.canSelectStage = true

slot0_0.getUIName = function(slot0)
	return nil
end

slot0_0.getGameController = function(slot0)
	return nil
end

slot0_0.getShowSide = function(slot0)
	return true
end

slot0_0.updateMainUI = function(slot0)
	local slot3, slot4, slot5, slot6, slot7, slot12, slot13
	if slot0:getShowSide() then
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
			setToggleEnabled(slot13, slot0.canSelectStage and slot11 <= slot5)
			triggerToggle(slot13, slot11 == slot5)
		end

		slot9 = slot6.rect.height
		slot10 = slot6:GetComponent(typeof(ScrollRect)).viewport.rect.height

		scrollTo(slot6, nil, 1 - math.clamp(slot6:GetChild(0).anchoredPosition.y - slot6:GetChild(slot5 - 1).anchoredPosition.y, 0, slot9 - slot10) / (slot9 - slot10))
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
	local slot1, slot3, slot4, slot5, slot6, slot2_1
	slot0_1.rtTitlePage = slot0_1._tf:Find("TitlePage")
	slot1 = slot0_1.rtTitlePage:Find("main")

	onButton(slot0_1, slot1:Find("btn_back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot1:Find("btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip["2023spring_minigame_help"].tip
		})
	end, SFX_PANEL)

	slot2_1 = slot0_1:GetMGData():GetSimpleValue("story")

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
			slot0_1:openUI("countdown")
		end)
	end, SFX_PANEL)

	slot0_1.stageIndex = 0

	if slot0_1:getShowSide() then
		local slot3_1
		slot3_1 = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop
		slot4 = slot1:Find("side_panel/award/content")
		slot0_1.itemList = UIItemList.New(slot4, slot4:GetChild(0))

		slot0_1.itemList:make(function (slot0, slot1_2, slot2)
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
		slot0_1.itemList:align(#slot3_1)
	end

	slot3 = slot0_1.rtTitlePage
	slot3 = slot3:Find("countdown")
	slot4 = slot3:Find("bg/Image")
	slot4 = slot4:GetComponent(typeof(DftAniEvent))

	slot4:SetEndEvent(function ()
		slot0_1:openUI()
		slot0_1.gameController:StartGame()
	end)

	slot4 = slot0_1.rtTitlePage
	slot4 = slot4:Find("pause")

	onButton(slot0_1, slot4:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1.gameController:ResumeGame()
	end, SFX_CONFIRM)

	slot5 = slot0_1.rtTitlePage
	slot5 = slot5:Find("exit")

	onButton(slot0_1, slot5:Find("window/btn_cancel"), function ()
		slot0_1:openUI()
		slot0_1.gameController:ResumeGame()
	end, SFX_CANCEL)
	onButton(slot0_1, slot5:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1.gameController:EndGame()
	end, SFX_CONFIRM)

	slot6 = slot0_1.rtTitlePage
	slot6 = slot6:Find("result")

	onButton(slot0_1, slot6:Find("window/btn_finish"), function ()
		slot0_1:openUI("main")
	end, SFX_CONFIRM)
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
	slot0:StoreDataToServer(slot1)
end

slot0_0.didEnter = function(slot0)
	slot0:initPageUI()
	slot0:initControllerUI()

	slot0.gameController = slot0:getGameController().New(slot0, slot0._tf)

	slot0:openUI("main")
end

slot0_0.initOpenUISwich = function(slot0_1)
	slot0_1.openSwitchDic = {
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
			slot0 = slot0_1:GetMGData():GetRuntimeData("elements")
			slot0 = slot0 or {}
			slot1 = slot0_1.gameController.point
			slot2 = slot0[1]
			slot2 = slot2 or 0
			slot3 = slot0_1.rtTitlePage:Find("result")

			setActive(slot3:Find("window/now/new"), slot2 < slot1)

			if slot2 <= slot1 then
				slot2 = slot1
				slot0[1] = slot1
			end

			slot0_1:SaveDataChange(slot0)
			setText(slot3:Find("window/high/Text"), slot2)
			setText(slot3:Find("window/now/Text"), slot1)

			slot4 = slot0_1:GetMGHubData()

			if (not slot0_1:getShowSide() or slot0_1.stageIndex == slot4.usedtime + 1) and slot4.count > 0 then
				slot0_1:SendSuccess(0)
			end
		end
	}
end

slot0_0.openUI = function(slot0, slot1)
	if not slot0.openSwitchDic then
		slot0:initOpenUISwich()
	end

	if slot0.status then
		setActive(slot0.rtTitlePage:Find(slot0.status), false)
	end

	if slot1 then
		setActive(slot0.rtTitlePage:Find(slot1), true)
	end

	slot0.status = slot1

	switch(slot1, slot0.openSwitchDic)
end

slot0_0.initBackPressSwitch = function(slot0_1)
	slot0_1.backPressSwitchDic = {
		main = function ()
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
	}
end

slot0_0.onBackPressed = function(slot0_1)
	if not slot0_1.backPressSwitchDic then
		slot0_1:initBackPressSwitch()
	end

	switch(slot0_1.status, slot0_1.backPressSwitchDic, function ()
		assert(slot0_1.gameController.isStart)
		slot0_1:openUI("pause")
	end)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
