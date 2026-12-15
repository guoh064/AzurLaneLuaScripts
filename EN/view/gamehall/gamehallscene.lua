local slot0_0
slot0_0 = class("GameHallScene", import("..base.BaseUI"))
slot0_0.open_with_list = false

slot0_0.getUIName = function(slot0)
	return "GameHallUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot4, slot6, slot10, slot11, slot1_1
	slot1_1 = {
		"char/mingshi",
		"weaponframes"
	}

	slot2 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	if not slot0.charController then
		slot0:initContainer()
	end

	slot3 = slot0.charController.shipNames or {}

	for slot7, slot8 in pairs(slot3) do
		slot2("char/" .. slot8)
	end

	slot4 = pg.TimeMgr.GetInstance():GetServerTime()

	for slot8, slot9 in ipairs(pg.game_room_template.all) do
		slot10 = pg.game_room_template[slot9]
		slot11 = slot10.unlock_time

		if pg.TimeMgr.GetInstance():Table2ServerTime({
			year = slot11[1][1],
			month = slot11[1][2],
			day = slot11[1][3],
			hour = slot11[2][1],
			min = slot11[2][2],
			sec = slot11[2][3]
		}) < slot4 then
			slot2("gamehallicon/" .. slot10.icon)
		end
	end

	slot6 = Item.getConfigData(pg.player_resource[GameRoomProxy.coin_res_id].itemid)

	if slot6 then
		slot2(slot6.icon)
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0)
	slot0:initContainer()
end

slot0_0.initContainer = function(slot0)
	if not slot0.charController then
		slot0.charController = GameHallContainerUI.New()
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	slot0_1:initTopUI()
	slot0_1:initHomeUI()

	slot1 = findTF(slot0_1._tf, "ad/container")

	slot0_1.charController:InitUI(slot1)

	slot0_1.freeCoinTf = findTF(slot1, "content/top/free")

	onButton(slot0_1, slot0_1.freeCoinTf, function ()
		local slot2, slot3, slot4
		slot2 = pg.gameset.game_coin_max.key_value - getProxy(GameRoomProxy):getCoin()
		slot3 = pg.gameset.game_coin_initial.key_value

		if slot2 == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("game_icon_max_full"))
		elseif slot2 < slot3 then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				content = i18n("game_icon_max"),
				onYes = function ()
					slot0_1:emit(GameHallMediator.GET_WEEKLY_COIN)
				end,
				onNo = function ()
				end
			})
		else
			slot0_1:emit(GameHallMediator.GET_WEEKLY_COIN)
		end
	end, SFX_CONFIRM)

	slot0_1.listPanelTf = findTF(slot0_1._tf, "ad/listPanel")
	slot0_1.listPanel = GameHallListPanel.New(slot0_1.listPanelTf, slot0_1)

	slot0_1.listPanel:setVisible(GameHallScene.open_with_list)

	GameHallScene.open_with_list = false
	slot0_1.exchangePanelTf = findTF(slot0_1._tf, "ad/exchangePanel")
	slot0_1.parentTf = findTF(slot0_1._tf, "ad")
	slot0_1.exchangePanel = GameHallExchangePanel.New(slot0_1.exchangePanelTf, slot0_1.parentTf, slot0_1)

	slot0_1:openExchangePanel(false)
	slot0_1:changeTitle(false)

	slot2 = Application.targetFrameRate or 60

	if slot2 > 60 then
		slot2 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot2, -1)

	slot0_1.timer:Start()
	slot0_1:updateUI()
end

slot0_0.initTopUI = function(slot0_1)
	slot0_1.btnBack = findTF(slot0_1._tf, "ad/topPanel/btnBack")
	slot0_1.btnHome = findTF(slot0_1._tf, "ad/topPanel/btnHome")
	slot0_1.btnHelp = findTF(slot0_1._tf, "ad/topPanel/btnHelp")
	slot0_1.btnCoin = findTF(slot0_1._tf, "ad/topPanel/coin")
	slot0_1.textCoin = findTF(slot0_1._tf, "ad/topPanel/coin/text")
	slot0_1.coinMax = pg.gameset.game_coin_max.key_value
	slot0_1.textCoinMaxTF = findTF(slot0_1._tf, "ad/topPanel/coin/max")

	setText(slot0_1.textCoinMaxTF, "MAX:" .. slot0_1.coinMax)
	onButton(slot0_1, slot0_1.btnCoin, function ()
		slot0_1:openExchangePanel(true)
	end)
	onButton(slot0_1, slot0_1.btnBack, function ()
		if slot0_1.listPanel:getVisible() then
			slot0_1.listPanel:setVisible(false)
			slot0_1:changeTitle(false)
			pg.SystemGuideMgr.GetInstance():Play(slot0_1)

			return
		end

		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnHome, function ()
		slot0_1:quickExitFunc()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.game_room_help.tip
		})
	end, SFX_CANCEL)
end

slot0_0.openExchangePanel = function(slot0, slot1)
	slot0.exchangePanel:setVisible(slot1)
end

slot0_0.ResUISettings = function(slot0)
	return {
		showType = bit.bor(PlayerResUI.TYPE_OIL, PlayerResUI.TYPE_GOLD)
	}
end

slot0_0.initHomeUI = function(slot0_1)
	slot0_1.btnShop = findTF(slot0_1._tf, "ad/adapt/btnShop")
	slot0_1.btnPlay = findTF(slot0_1._tf, "ad/adapt/btnPlay")

	onButton(slot0_1, slot0_1.btnPlay, function ()
		slot0_1.listPanel:setVisible(true)
		slot0_1:changeTitle(true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnShop, function ()
		slot0_1:emit(GameHallMediator.OPEN_GAME_SHOP)
	end, SFX_CANCEL)

	slot0_1.topShop = findTF(slot0_1._tf, "ad/container/content/top/btnShop")
	slot0_1.topGame = findTF(slot0_1._tf, "ad/container/content/top/btnGameList")

	onButton(slot0_1, slot0_1.topGame, function ()
		slot0_1.listPanel:setVisible(true)
		slot0_1:changeTitle(true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.topShop, function ()
		slot0_1:emit(GameHallMediator.OPEN_GAME_SHOP)
	end, SFX_CANCEL)
end

slot0_0.updateUI = function(slot0)
	setActive(slot0.freeCoinTf, getProxy(GameRoomProxy):getWeekly())
	setText(slot0.textCoin, getProxy(GameRoomProxy):getCoin())
end

slot0_0.onTimer = function(slot0)
	slot0.charController:step()
end

slot0_0.changeTitle = function(slot0, slot1)
	setActive(findTF(slot0._tf, "ad/topPanel/title_list"), slot1)
	setActive(findTF(slot0._tf, "ad/topPanel/title_main"), not slot1)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.listPanel:getVisible() then
		slot0.listPanel:setVisible(false)
		slot0:changeTitle(false)

		return
	end

	if slot0.exchangePanel:getVisible() then
		slot0.exchangePanel:setVisible(false)

		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.willExit = function(slot0)
	slot0.charController:Dispose()

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot0.listPanel:getVisible() then
		GameHallScene.open_with_list = true
	end

	slot0.exchangePanel:dispose()
	slot0.listPanel:dispose()
end

return slot0_0
