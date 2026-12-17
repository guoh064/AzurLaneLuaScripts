local slot0_0
slot0_0 = class("OreMiniGameView", import("view.miniGame.MiniGameTemplateView"))

slot0_0.getUIName = function(slot0)
	return "OreMiniGameUI"
end

slot0_0.getGameController = function(slot0)
	return OreMiniGameController
end

slot0_0.getShowSide = function(slot0)
	return false
end

slot0_0.initPageUI = function(slot0_1)
	local slot1, slot3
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

	slot1 = slot0_1.rtTitlePage
	slot1 = slot1:Find("main/res_bar")

	LoadImageSpriteAsync(Item.getConfigData(pg.activity_template[ActivityConst.ISLAND_GAME_ID].config_client.item_id).icon, "", slot1:Find("icon"), true)
	setText(slot1:Find("num"), slot0_1:GetMGHubData().count)
	onButton(slot0_1, slot1, function ()
		slot0_1:emit(BaseMiniGameMediator.OPEN_SUB_LAYER, {
			mediator = IslandGameLimitMediator,
			viewComponent = IslandGameLimitLayer
		})
	end, SFX_CANCEL)
end

slot0_0.updateMainUI = function(slot0)
	local slot2
	slot0_0.super.updateMainUI(slot0)

	slot2 = pg.activity_template[ActivityConst.ISLAND_GAME_ID].config_client.item_id

	setText(slot0.rtTitlePage:Find("main/res_bar"):Find("num"), slot0:GetMGHubData().count)
end

slot0_0.willExit = function(slot0)
	slot0.gameController:willExit()
end

return slot0_0
