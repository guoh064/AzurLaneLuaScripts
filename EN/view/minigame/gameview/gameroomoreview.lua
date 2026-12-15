local slot0_0
slot0_0 = class("GameRoomOreView", import("view.miniGame.MiniGameTemplateView"))

slot0_0.getUIName = function(slot0)
	return "GameRoomOreUI"
end

slot0_0.getGameController = function(slot0)
	return OreMiniGameController
end

slot0_0.getShowSide = function(slot0)
	return false
end

slot0_0.initPageUI = function(slot0_1)
	local slot3
	slot0_0.super.initPageUI(slot0_1)

	slot3 = slot0_1.rtTitlePage

	onButton(slot0_1, slot3:Find("main/btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ore_minigame_help.tip
		})
	end, SFX_PANEL)

	slot3 = slot0_1.rtTitlePage

	onButton(slot0_1, slot3:Find("result/window/btn_finish"), function ()
		slot0_1:openUI("main")
		slot0_1.gameController:ResetGame()
	end, SFX_CONFIRM)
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
			slot0 = slot0_1:GetMGData():GetRuntimeData("elements") or {}
			slot1 = slot0_1.gameController.point
			slot2 = getProxy(GameRoomProxy):getRoomScore(slot0_1:getGameRoomData().id)
			slot3 = slot0_1.rtTitlePage:Find("result")

			setActive(slot3:Find("window/now/new"), slot2 < slot1)

			if slot2 <= slot1 then
				slot2 = slot1
				slot0[1] = slot1
			end

			slot0_1:StoreDataToServer({
				slot2
			})
			setText(slot3:Find("window/high/Text"), slot2)
			setText(slot3:Find("window/now/Text"), slot1)

			slot4 = slot0_1:GetMGHubData()

			slot0_1:SendSuccess(slot1)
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

	if slot1 == "main" then
		slot0:openCoinLayer(true)
	else
		slot0:openCoinLayer(false)
	end

	if slot1 then
		setActive(slot0.rtTitlePage:Find(slot1), true)
	end

	slot0.status = slot1

	switch(slot1, slot0.openSwitchDic)
end

slot0_0.updateMainUI = function(slot0)
	slot0_0.super.updateMainUI(slot0)
end

slot0_0.willExit = function(slot0)
	slot0.gameController:willExit()
end

return slot0_0
