local slot0_0, slot1_0
slot0_0 = class("GameRoomDOAPPView", import("view.miniGame.MiniGameTemplateView"))
slot0_0.canSelectStage = false

slot0_0.getUIName = function(slot0)
	return "GameRoomDOAPPUI"
end

slot0_0.getGameController = function(slot0)
	return DOAPPMiniGameController
end

slot0_0.initPageUI = function(slot0_1)
	local slot2, slot3, slot4, slot1_1
	slot0_0.super.initPageUI(slot0_1)

	slot3 = slot0_1.rtTitlePage

	onButton(slot0_1, slot3:Find("main/btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.doa_minigame_help.tip
		})
	end, SFX_PANEL)

	slot1_1 = slot0_1:GetMGData()
	slot1_1 = slot1_1:GetSimpleValue("story")
	slot4 = slot0_1.rtTitlePage

	onButton(slot0_1, slot4:Find("main/btn_start"), function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = checkExist(slot1_1, {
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
			slot0_1:openUI("select")
			slot0_1:openCoinLayer(false)
		end)
	end, SFX_PANEL)

	slot2 = slot0_1.rtTitlePage
	slot2 = slot2:Find("select")

	onButton(slot0_1, slot2:Find("btn_back"), function ()
		slot0_1:openUI("main")
		slot0_1:openCoinLayer(true)
		slot0_1:openCoinLayer(true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot2:Find("btn/confirm"), function ()
		if not slot0_1.character then
			pg.TipsMgr.GetInstance():ShowTips("without selected character")

			return
		end

		slot0_1.gameController:ResetGame()
		slot0_1.gameController:ReadyGame({
			name = slot0_1.character
		})
		slot0_1:openUI("countdown")
	end, SFX_CONFIRM)
	eachChild(slot2:Find("content"), function (slot0_2)
		setText(slot0_2:Find("name/Text"), i18n("doa_minigame_" .. slot0_2.name))
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1.character = slot0_2.name

				setAnchoredPosition(slot0_2:Find(slot0_2.name), {
					x = 70
				})
				quickPlayAnimator(slot0_2:Find(slot0_2.name .. "/Image"), "Win")
			else
				if slot0_1.character == slot0_2.name then
					slot0_1.character = nil
				end

				setAnchoredPosition(slot0_2:Find(slot0_2.name), {
					x = 110
				})
				quickPlayAnimator(slot0_2:Find(slot0_2.name .. "/Image"), "Idle")
			end
		end, SFX_PANEL)
	end)
end

slot1_0 = function(slot0, slot1_1, slot2_1, slot3)
	eachChild(slot0:Find("mask"), function (slot0)
		setActive(slot0, slot0.name == slot1_1)
	end)
	setText(slot0:Find("name/Text"), i18n("doa_minigame_" .. slot1_1))
	eachChild(slot0:Find("name/Text"), function (slot0)
		setActive(slot0, slot0.name == slot1_1)
	end)
	setActive(slot0:Find("result/lose"), slot3 < 0)
	setActive(slot0:Find("result/win"), slot3 > 0)
	eachChild(slot0:Find("point"), function (slot0)
		setActive(slot0, tonumber(slot0.name) <= slot2_1)
	end)
end

slot0_0.initOpenUISwich = function(slot0_1)
	slot0_0.super.initOpenUISwich(slot0_1)

	slot0_1.openSwitchDic.result = function()
		local slot0
		slot1_0(slot0_1.rtTitlePage:Find("result/window/self"), slot0_1.gameController:GetResultInfo(false))
		slot1_0(slot0_1.rtTitlePage:Find("result/window/other"), slot0_1.gameController:GetResultInfo(true))

		slot0 = slot0_1:GetMGHubData()

		slot0_1:SendSuccess(0)
	end

	slot0_1.openSwitchDic.select = function()
		triggerToggle(slot0_1.rtTitlePage:Find("select/content/Marie"), true)
	end
end

slot0_0.initBackPressSwitch = function(slot0_1)
	slot0_0.super.initBackPressSwitch(slot0_1)

	slot0_1.backPressSwitchDic.select = function()
		slot0_1:openUI("main")
		slot0_1:openCoinLayer(true)
	end
end

slot0_0.willExit = function(slot0)
	slot0.gameController:willExit()
end

slot0_0.getShowSide = function(slot0)
	return false
end

return slot0_0
