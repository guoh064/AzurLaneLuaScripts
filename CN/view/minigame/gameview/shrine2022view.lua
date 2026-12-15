local slot0_0
slot0_0 = class("Shrine2022View", import("..BaseMiniGameView"))
slot0_0.SHRINE_SELECT_SHIP_VIEW_CLS = Shrine2022SelectShipView
slot0_0.SHRINE_SHIP_WORD_VIEW_CLS = Shrine2022ShipWordView
slot0_0.SHRINE_SELECT_BUFF_VIEW_CLS = Shrine2022SelectBuffView

slot0_0.getUIName = function(slot0)
	return "Shrine2022UI"
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:initData()
	slot0:updateDataView()
	slot0:updateCardList()
	slot0:updateCardBuffTag()
	slot0:updateCommanderBuff()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.shrineSelectShipView and slot0.shrineSelectShipView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineSelectShipView:closeSelf()
	elseif slot0.shrineSelectBuffView and slot0.shrineSelectBuffView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineSelectBuffView:closeMySelf()
	elseif slot0.shrineShipWordView and slot0.shrineShipWordView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineShipWordView:closeMySelf()
	else
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot2_1
	slot2_1 = slot1.argList
	slot3 = slot2_1[1]
	slot4 = slot2_1[2]

	slot0_1:PrintLog("后端返回,游戏ID,操作类型", slot3, slot4)

	if slot3 == slot0_1.commanderGameID then
		if slot4 == 1 then
			slot0_1:updateDataView()
			slot0_1:updateCommanderBuff()
		elseif slot4 == 2 then
			slot5 = slot0_1.playerProxy:getData()

			slot5:consume({
				gold = slot0_1:GetMGData():getConfig("config_data")[1]
			})
			slot0_1.playerProxy:updatePlayer(slot5)
			slot0_1:updateDataView()
			slot0_1:updateCommanderBuff(true)
		elseif slot4 == 3 then
			slot5 = slot0_1.playerProxy:getData()

			slot5:consume({
				gold = slot0_1:GetMGData():getConfig("config_data")[1]
			})
			slot0_1.playerProxy:updatePlayer(slot5)
		end
	elseif slot3 == slot0_1.shipGameID then
		if slot4 == 1 then
			slot0_1:updateDataView()
			slot0_1:updateCommanderBuff()
		elseif slot4 == 2 then
			slot5 = slot0_1.playerProxy:getData()

			slot5:consume({
				gold = slot0_1:getShipGameData():getConfig("config_data")[1]
			})
			slot0_1.playerProxy:updatePlayer(slot5)

			slot6 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SHRINE)

			if slot6 and not slot6:isEnd() then
				slot6.data2 = slot6.data2 + 1

				getProxy(ActivityProxy):updateActivity(slot6)
			end

			slot0_1:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
				slot0_1.commanderGameID,
				1
			})
			slot0_1:updateCardList()
			slot0_1:updateCardBuffTag()
			slot0_1:openFakeDrop(function ()
				slot0_1:openShipWordView(slot2_1[5])
			end)
		end
	end
end

slot0_0.OnModifyMiniGameDataDone = function(slot0, slot1)
end

slot0_0.willExit = function(slot0)
	if slot0.shrineSelectShipView and slot0.shrineSelectShipView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineSelectShipView:Destroy()
	elseif slot0.shrineSelectBuffView and slot0.shrineSelectBuffView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineSelectBuffView:Destroy()
	elseif slot0.shrineShipWordView and slot0.shrineShipWordView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineShipWordView:Destroy()
	end

	slot0:cleanManagedTween()
end

slot0_0.setUIData = function(slot0)
	local slot3, slot4
	slot1 = slot0._tf:Find("Res")
	slot3 = getImageSprite(slot1:Find("CurBuff2"))
	slot4 = getImageSprite(slot1:Find("CurBuff3"))
	slot0.curBuffSpriteList = {
		getImageSprite(slot1:Find("CurBuff1")),
		slot3,
		slot4
	}
	slot0.shipCardSpriteList = {}

	for slot8 = 1, 7 do
		slot9 = "shipcard_" .. slot8

		table.insert(slot0.shipCardSpriteList, LoadSprite("Shrine2022/" .. slot9, slot9))
	end

	slot0.curBuffPosStart = 160
	slot0.curBuffPosEnd = -70
end

slot0_0.updateShipCardUI = function(slot0, slot1, slot2)
	setImageSprite(slot1, slot0.shipCardSpriteList[slot2], true)
end

slot0_0.initData = function(slot0)
	slot0.playerProxy = getProxy(PlayerProxy)
	slot0.miniGameProxy = getProxy(MiniGameProxy)
	slot0.commanderGameID = slot0.contextData.miniGameId
	slot0.shipGameID = pg.mini_game[slot0.commanderGameID].simple_config_data.shipGameID
	slot0.cardPosList = {
		{
			x = -447,
			y = 205
		},
		{
			x = -154,
			y = 205
		},
		{
			x = 145,
			y = 205
		},
		{
			x = 445,
			y = 205
		},
		{
			x = -299,
			y = -160
		},
		{
			x = 0,
			y = -160
		},
		{
			x = 302,
			y = -160
		}
	}

	if not slot0:isInitedShipGameData() then
		slot0:PrintLog("请求舰娘游戏数据", slot0.shipGameID)
		slot0:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
			slot0.shipGameID,
			1
		})
	end

	if not slot0:isInitedCommanderGameData() then
		slot0:PrintLog("请求指挥官游戏数据", slot0.commanderGameID)
		slot0:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
			slot0.commanderGameID,
			1
		})
	end
end

slot0_0.findUI = function(slot0)
	slot1 = slot0._tf:Find("Adapt")
	slot0.tipGoldTF = slot1:Find("TipGold")
	slot0.backBtn = slot1:Find("BackBtn")
	slot0.helpBtn = slot1:Find("HelpBtn")
	slot2 = slot0._tf:Find("Data")
	slot0.countText = slot2:Find("Count")
	slot0.goldText = slot2:Find("Gold")
	slot0.countText2 = slot2:Find("Count2")
	slot0.cardTpl = slot0._tf:Find("CardTpl")
	slot0.cardContainer = slot0._tf:Find("CardContainer")
	slot0.cardUIItemList = UIItemList.New(slot0.cardContainer, slot0.cardTpl)
	slot0.selectBuffBtn = slot0._tf:Find("Decorate/String/SelectBuffBtn")
	slot0.selectBuffLight = slot0._tf:Find("Decorate/String/SelectBuffLight")
	slot0.curBuffTF = slot0._tf:Find("Decorate/String/SelectBuffBtn/CurBuff")
	slot0.curBuffImg = slot0.curBuffTF:Find("BuffImg")

	slot0:setUIData()
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.Pray_activity_tips1.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.selectBuffBtn, function ()
		slot0_1:openSelectBuffView()
	end, SFX_PANEL)
end

slot0_0.updateDataView = function(slot0)
	local slot5
	if not slot0:isInitedCommanderGameData() then
		slot0:PrintLog("无指挥官数据,返回")

		return
	end

	slot0:PrintLog("刷新指挥官次数与金币")

	slot1 = slot0:GetMGData():GetRuntimeData("count")

	setText(slot0.countText, slot1)
	setText(slot0.countText2, slot0:getShipGameData():GetRuntimeData("count"))
	setText(slot0.goldText, slot0.playerProxy:getData().gold)

	slot5 = slot0:isHaveCommanderBuff()

	setActive(slot0.selectBuffLight, slot1 > 0 and not slot5)
end

slot0_0.updateCardList = function(slot0_1)
	local slot1, slot2, slot3, slot4
	if not slot0_1:isInitedShipGameData() then
		slot0_1:PrintLog("无舰娘数据,返回")

		return
	end

	slot0_1:PrintLog("刷新舰娘显示")

	slot0_1.cardTFList = {}

	slot0_1.cardUIItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1 + 1
			slot0_1.cardTFList[slot3_2] = slot2

			slot0_1:updateCardImg(slot3_2)
			setLocalPosition(slot2, slot0_1.cardPosList[slot3_2])
			onButton(slot0_1, slot2:Find("Empty"), function ()
				slot0_1:openSelectShipView(slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot2:Find("Ship"), function ()
				slot0_1:openShipWordView(slot0_1:getSelectedShipByCardIndex(slot3_2))
			end, SFX_PANEL)
		end
	end)

	slot1 = slot0_1:getShipGameData():GetRuntimeData("count")
	slot2 = slot0_1:getSelectedShipCount()
	slot3 = #slot0_1:getShipGameData():getConfig("config_data")[2]
	slot4 = slot1 + slot2
	slot4 = slot3 < slot4 and slot3 or slot1 + slot2

	slot0_1:PrintLog("舰娘次数相关", slot1, slot2, slot4)
	slot0_1.cardUIItemList:align(slot4)
end

slot0_0.updateCardImg = function(slot0, slot1)
	local slot4, slot5
	slot2 = slot0.cardTFList[slot1]
	slot3 = slot2:Find("Empty")
	slot4 = slot2:Find("Ship")
	slot5 = slot0:getSelectedShipByCardIndex(slot1)

	if slot5 > 0 then
		slot0:updateShipCardUI(slot4, slot5)
	end

	setActive(slot3, slot5 == 0)
	setActive(slot4, slot5 > 0)
end

slot0_0.updateCardSelecting = function(slot0, slot1, slot2)
	setActive(slot0.cardTFList[slot1]:Find("Selecting"), slot2)
end

slot0_0.updateCardBuffTag = function(slot0)
	local slot4
	if not slot0:isInitedShipGameData() then
		slot0:PrintLog("无舰娘数据,返回")

		return
	end

	slot0:PrintLog("刷新舰娘BuffTtag")

	for slot4, slot5 in ipairs(slot0.cardTFList) do
		setActive(slot5:Find("Ship/Buff"), false)
	end

	slot3 = slot0:getShipGameData():getConfig("config_data")[2]
	slot4 = nil

	for slot8, slot9 in ipairs(slot0.playerProxy:getData().buff_list) do
		slot4 = table.indexof(slot3, slot9.id, 1)

		if slot4 then
			if pg.TimeMgr.GetInstance():GetServerTime() < slot9.timestamp then
				setActive(slot0.cardTFList[slot0:getCardIndexByShip(slot4)]:Find("Ship/Buff"), true)

				break
			end

			slot4 = nil

			break
		end
	end
end

slot0_0.updateCommanderBuff = function(slot0_1, slot1)
	local slot4, slot5, slot10
	if not slot0_1:isInitedCommanderGameData() then
		slot0_1:PrintLog("无指挥官数据,返回")

		return
	end

	slot0_1:PrintLog("刷新指挥官Buff")

	slot4 = slot0_1:GetMGData():getConfig("config_data")[2]
	slot5 = nil

	for slot9_1, slot10 in ipairs(slot0_1.playerProxy:getData().buff_list) do
		slot5 = table.indexof(slot4, slot10.id, 1)

		if slot5 then
			if pg.TimeMgr.GetInstance():GetServerTime() < slot10.timestamp then
				setImageSprite(slot0_1.curBuffImg, slot0_1.curBuffSpriteList[slot5])
				setActive(slot0_1.curBuffTF, true)

				break
			end

			slot5 = nil

			break
		end
	end

	if not slot5 then
		setActive(slot0_1.curBuffTF, false)
	elseif slot1 then
		local slot6_1, slot7_1, slot9_1
		slot6_1 = slot0_1.curBuffPosStart
		slot7_1 = slot0_1.curBuffPosEnd
		slot9_1 = {
			x = rtf(slot0_1.curBuffTF).localPosition.x,
			y = slot6_1
		}

		setLocalPosition(slot0_1.curBuffTF, slot9_1)

		slot10 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.curBuffTF), 0, 1, 0.5)
		slot10 = slot10:setEase(LeanTweenType.easeOutBack)

		slot10:setOnUpdate(System.Action_float(function (slot0)
			slot9_1.y = slot6_1 + (slot7_1 - slot6_1) * slot0

			setAnchoredPosition(slot0_1.curBuffTF, slot9_1)
		end))
	end
end

slot0_0.openSelectShipView = function(slot0_1, slot1_1)
	if slot0_1.playerProxy:getData().gold < slot0_1:getShipGameData():getConfig("config_data")[1] then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot0_1:updateCardSelecting(slot1_1, true)
	setActive(slot0_1.tipGoldTF, false)

	slot0_1.shrineSelectShipView = slot0_1.SHRINE_SELECT_SHIP_VIEW_CLS.New(slot0_1._tf.parent, slot0_1.event, {
		shipGameID = slot0_1.shipGameID,
		selectingCardIndex = slot1_1,
		onClose = function ()
			local slot0, slot2
			slot0_1:updateCardSelecting(slot1_1, false)
			setActive(slot0_1.tipGoldTF, true)

			slot0 = slot0_1.cardTFList[slot1_1]
			slot2 = slot0:Find("Ship")

			setActive(slot0:Find("Empty"), true)
			setActive(slot2, false)
		end,
		onSelect = function (slot0)
			local slot1, slot2, slot3
			slot1 = slot0_1.cardTFList[slot1_1]
			slot2 = slot1:Find("Empty")
			slot3 = slot1:Find("Ship")

			slot0_1:updateShipCardUI(slot3, slot0)
			setActive(slot2, false)
			setActive(slot3, true)
		end,
		onConfirm = function (slot0)
			local slot1, slot2
			slot1 = slot0_1:getShipGameData()

			if slot1:GetRuntimeData("count") <= 0 then
				slot0_1:PrintLog("Error, count <= 0")
			else
				slot2 = slot1:getConfig("config_data")[2][slot0]

				slot0_1:PrintLog("发送选船操作", slot0_1.shipGameID, 2, slot2, slot1_1, slot0)
				slot0_1:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
					slot0_1.shipGameID,
					2,
					slot2,
					slot1_1,
					slot0
				})
			end
		end
	})

	slot0_1.shrineSelectShipView:Reset()
	slot0_1.shrineSelectShipView:Load()
end

slot0_0.openSelectBuffView = function(slot0_1)
	if slot0_1.playerProxy:getData().gold < slot0_1:GetMGData():getConfig("config_data")[1] then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if slot0_1:GetMGData():GetRuntimeData("count") <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("pray_cant_tips"))

		return
	end

	slot0_1.shrineSelectBuffView = slot0_1.SHRINE_SELECT_BUFF_VIEW_CLS.New(slot0_1._tf.parent, slot0_1.event, {
		onClose = function ()
		end,
		onSelect = function (slot0)
			local slot1, slot2
			slot1 = slot0_1:GetMGData()

			if slot1:GetRuntimeData("count") <= 0 then
				slot0_1:PrintLog("Error, count <= 0")
			else
				slot2 = slot1:getConfig("config_data")[2][slot0]

				slot0_1:PrintLog("发送选Buff操作", slot0_1.commanderGameID, 2, slot2)
				slot0_1:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
					slot0_1.commanderGameID,
					2,
					slot2
				})
			end
		end
	})

	slot0_1.shrineSelectBuffView:Reset()
	slot0_1.shrineSelectBuffView:Load()
end

slot0_0.openShipWordView = function(slot0, slot1)
	slot0.shrineShipWordView = slot0.SHRINE_SHIP_WORD_VIEW_CLS.New(slot0._tf, slot0.event, {
		curSelectShip = slot1
	})

	slot0.shrineShipWordView:Reset()
	slot0.shrineShipWordView:Load()
end

slot0_0.openFakeDrop = function(slot0, slot1_1)
	local slot2
	slot2 = slot0:getShipGameData()
	slot2 = slot2:getConfig("simple_config_data")

	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = AwardInfoMediator,
		viewComponent = AwardInfoLayer,
		data = {
			items = {
				{
					type = slot2[1],
					id = slot2[2],
					count = slot2[3]
				}
			}
		},
		onRemoved = function ()
			if slot1_1 then
				slot1_1()
			end
		end
	}))
end

slot0_0.isInitedCommanderGameData = function(slot0)
	if not slot0:GetMGData():GetRuntimeData("isInited") then
		return false
	else
		return true
	end
end

slot0_0.isInitedShipGameData = function(slot0)
	if not slot0:getShipGameData():GetRuntimeData("isInited") then
		return false
	else
		return true
	end
end

slot0_0.isHaveCommanderBuff = function(slot0)
	local slot4
	slot3 = slot0:GetMGData():getConfig("config_data")[2]
	slot4 = nil

	for slot8, slot9 in ipairs(slot0.playerProxy:getData().buff_list) do
		slot4 = table.indexof(slot3, slot9.id, 1)

		if slot4 then
			if pg.TimeMgr.GetInstance():GetServerTime() < slot9.timestamp then
				return slot4
			else
				return nil
			end
		end
	end

	return slot4
end

slot0_0.getSelectedShipByCardIndex = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0:getShipGameData():GetRuntimeData("kvpElements")[1]) do
		if slot7.key == slot1 then
			return slot7.value
		end
	end

	return 0
end

slot0_0.getCardIndexByShip = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0:getShipGameData():GetRuntimeData("kvpElements")[1]) do
		if slot7.value == slot1 then
			return slot7.key
		end
	end

	return 0
end

slot0_0.getSelectedShipCount = function(slot0)
	slot1 = 0

	return #slot0:getShipGameData():GetRuntimeData("kvpElements")[1]
end

slot0_0.getShipGameData = function(slot0)
	return slot0.miniGameProxy:GetMiniGameData(slot0.shipGameID)
end

slot0_0.PrintLog = function(slot0, ...)
	if IsUnityEditor then
		print(...)
	end
end

slot0_0.IsNeedShowTipWithoutActivityFinalReward = function()
	local slot1, slot3, slot5, slot7, slot8
	slot0 = false
	slot1 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_3)

	if slot1 then
		slot0 = (slot1:GetRuntimeData("count") or 0) > 0
	end

	slot2 = nil
	slot3 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_3)

	if slot3 then
		slot5 = slot3:getConfig("config_data")[2]

		for slot9, slot10 in ipairs(getProxy(PlayerProxy):getData().buff_list) do
			if table.indexof(slot5, slot10.id, 1) then
				if slot10.timestamp < pg.TimeMgr.GetInstance():GetServerTime() then
					slot2 = nil
				end

				break
			end
		end
	end

	if slot2 then
		slot0 = false
	end

	slot4 = false
	slot5 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_5)

	if slot5 then
		slot4 = (slot5:GetRuntimeData("count") or 0) > 0
	end

	slot6 = nil
	slot7 = getProxy(MiniGameProxy)
	slot8 = slot7
	slot7 = slot7.GetMiniGameDataByType(slot8, MiniGameConst.MG_TYPE_5)

	if slot7 then
		slot8 = getProxy(PlayerProxy):getData()
		slot9 = slot7:getConfig("config_data")[2]

		for slot13, slot14 in ipairs(slot8.buff_list) do
			if table.indexof(slot9, slot14.id, 1) then
				if slot14.timestamp < pg.TimeMgr.GetInstance():GetServerTime() then
					slot6 = nil
				end

				break
			end
		end
	end

	if slot6 then
		slot4 = false
	end

	return slot0 or slot4
end

slot0_0.IsNeedShowTipForShipCount = function()
	local slot1, slot3
	slot0 = false
	slot1 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_5)

	if slot1 then
		slot0 = (slot1:GetRuntimeData("count") or 0) > 0
	end

	slot2 = nil
	slot3 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_5)

	if slot3 then
		slot5 = slot3:getConfig("config_data")[2]

		for slot9, slot10 in ipairs(getProxy(PlayerProxy):getData().buff_list) do
			if table.indexof(slot5, slot10.id, 1) then
				if slot10.timestamp < pg.TimeMgr.GetInstance():GetServerTime() then
					slot2 = nil
				end

				break
			end
		end
	end

	if slot2 then
		slot0 = false
	end

	return slot0
end

return slot0_0
