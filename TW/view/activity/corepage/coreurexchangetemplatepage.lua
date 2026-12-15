local slot0_0
slot0_0 = class("CoreURExchangeTemplatePage", import("view.activity.CorePage.CoreActivityPage"))
slot0_0.SP_FIRST = 1
slot0_0.SP_DAILY = 2
slot0_0.RANDOM_DAILY = 3
slot0_0.CHALLANGE = 4
slot0_0.MINI_GAME = 5
slot0_0.SHOP_BUY = 6
slot0_0.GO_TASK = 7
slot0_0.MINI_GAME_ACT = 8

slot0_0.OnInit = function(slot0)
	slot0.shopProxy = getProxy(ShopsProxy)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.shopProxy = getProxy(ShopsProxy)
	slot0._tasksTF = slot0._tf:Find("AD/tasks")
	slot0._taskTpl = slot0._tf:Find("AD/task_tpl")
	slot0._ptTip = slot0._tf:Find("pt_tip")
	slot0._tipText = slot0._ptTip:Find("bg/Text")
	slot0._btnSimulate = slot0._tf:Find("AD/btn_simulate")
	slot0._btnExchange = slot0._tf:Find("AD/btn_exchange")
	slot0._btnHelp = slot0._tf:Find("AD/btn_help")
	slot0._ptText = slot0._tf:Find("AD/icon/pt")
	slot0.uilist = UIItemList.New(slot0._tasksTF, slot0._taskTpl)

	setActive(slot0._taskTpl, false)

	slot0._msgBox = slot0._tf:Find("msg_box")
	slot0._msgBoxBtnCancel = slot0._tf:Find("msg_box/btn_cancel")
	slot0._msgBoxBtnConfirm = slot0._tf:Find("msg_box/btn_confirm")
	slot0._msgBoxLabel = slot0._tf:Find("msg_box/label/text_cn")
	slot0._msgBoxItem = slot0._tf:Find("msg_box/item/IconTpl")
	slot0._msgBoxItemName = slot0._tf:Find("msg_box/item/name")
	slot0._msgBoxItemDesc = slot0._tf:Find("msg_box/item/desc")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.config = slot0.activity:getConfig("config_client")
	slot0.taskConfig = slot0.config.taskConfig
	slot0.ptDrop = slot0.activity:GetConfigClientPTDrop()
	slot0.uptDrop = slot0.activity:GetConfigClientURPTDrop()
	slot0.goodsId = slot0.config.goodsId
	slot0.shopId = slot0.config.shopId
	slot0.length = #slot0.goodsId + 1
	slot0.actShop = slot0.shopProxy:getActivityShopById(slot0.shopId)
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2
	setText(slot0_1._tipText, i18n("UrExchange_Pt_NotEnough"))

	slot1 = getProxy(ActivityProxy)
	slot2 = slot1
	slot1 = slot1.getActivityById(slot2, slot0_1.config.activitytime)
	slot0_1.isLinkActOpen = slot1 and not slot1:isEnd()

	setActive(slot0_1._tasksTF, slot0_1.isLinkActOpen)
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot1, slot2)
		end
	end)
	onButton(slot0_1, slot0_1._btnSimulate, function ()
		local slot1
		if slot0_1.config.expedition == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tech_simulate_closed"))
		else
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("blueprint_simulation_confirm"),
				onYes = function ()
					slot0_1:emit(ActivityMediator.ON_SIMULATION_COMBAT, {
						warnMsg = "tech_simulate_quit",
						stageId = slot0_1.config.expedition
					}, function ()
					end, SFX_PANEL)
				end
			})
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1._msgBoxBtnCancel, function ()
		slot0_1:closeMsgBox()
	end)
	onButton(slot0_1, slot0_1._msgBox, function ()
		slot0_1:closeMsgBox()
	end)
	onButton(slot0_1, slot0_1._msgBoxBtnConfirm, function ()
		slot0_1:closeMsgBox()
		slot0_1:emit(ActivityMediator.ON_ACT_SHOPPING, slot0_1.shopId, 1, slot0_1.curGoods.id, 1)
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildUrRedeem(slot0_1.curGoods.commodity_id, 2))
	end)
	onButton(slot0_1, slot0_1._btnExchange, function ()
		local slot0
		if slot0_1.canExchange then
			slot0 = Drop.Create({
				slot0_1.curGoods.commodity_type,
				slot0_1.curGoods.commodity_id,
				1
			})

			updateDrop(slot0_1._msgBoxItem, slot0)
			setText(slot0_1._msgBoxItemName, slot0:getName())
			setText(slot0_1._msgBoxItemDesc, slot0.desc)
			pg.UIMgr.GetInstance():BlurPanel(slot0_1._msgBox)
			setActive(slot0_1._msgBox, true)

			slot0_1.isMsgBoxShow = true
		else
			setActive(slot0_1._ptTip, true)

			slot0_1.leantween = LeanTween.delayedCall(1, System.Action(function ()
				setActive(slot0_1._ptTip, false)
			end)).uniqueId
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("UrExchange_Pt_help")
		})
	end, SFX_PANEL)
end

slot0_0.CheckSingleTask = function(slot0)
	local slot1, slot2
	slot1 = getProxy(TaskProxy)
	slot2 = slot1:getTaskById(slot0)
	slot2 = slot2 or slot1:getFinishTaskById(slot0)

	if slot2 then
		return slot2:getTaskStatus()
	else
		return -1
	end
end

slot0_0.taskTypeDic = {
	[slot0_0.SP_FIRST] = function (slot0_1, slot1_1)
		local slot2
		slot2 = slot0_0.CheckSingleTask(slot1_1[1]) == 2 and 1 or 0

		return slot2 .. "/1", slot2 ~= 1 and function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
				page = TaskScene.PAGE_TYPE_ACT,
				targetId = slot1_1[1]
			})
		end or nil
	end,
	[slot0_0.SP_DAILY] = function (slot0_1, slot1_1)
		local slot3, slot4
		slot3 = getProxy(ChapterProxy):getChapterById(slot1_1[1])
		slot4 = slot3:isUnlock() and slot3:isPlayerLVUnlock() and not slot3:enoughTimes2Start()

		return slot4 and "1/1" or "0/1", not slot4 and function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.LEVEL, {
				mapIdx = pg.chapter_template[slot1_1[1]].map
			})
		end or nil
	end,
	[slot0_0.RANDOM_DAILY] = function (slot0_1, slot1)
		local slot3, slot4, slot5, slot9, slot11, slot2_1
		slot2_1 = nil

		slot3 = function()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
				page = TaskScene.PAGE_TYPE_ACT,
				targetId = slot2_1
			})
		end

		slot4 = 0
		slot5 = 0

		for slot9, slot10 in pairs(slot1) do
			slot11 = slot0_0.CheckSingleTask(slot10)

			if slot11 == 2 then
				slot5 = slot5 + 1
			elseif slot11 == 1 or slot11 == 0 then
				slot4 = slot4 + 1
				slot2_1 = slot10
			end
		end

		slot9 = slot4 + slot5

		return slot5 .. "/" .. slot9, slot4 ~= 0 and slot3 or nil
	end,
	[slot0_0.CHALLANGE] = function (slot0_1, slot1)
		local slot2, slot7, slot9, slot3_1
		slot2 = 0
		slot3_1 = nil

		for slot7, slot8 in pairs(slot1) do
			slot9 = slot0_0.CheckSingleTask(slot8) == 2 and 1 or 0
			slot2 = slot2 + slot9

			if slot9 == 0 then
				slot3_1 = slot3_1 or slot8
			end
		end

		slot7 = #slot1

		return slot2 .. "/" .. #slot1, slot2 ~= slot7 and function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
				page = TaskScene.PAGE_TYPE_ACT,
				targetId = slot3_1
			})
		end or nil
	end,
	[slot0_0.MINI_GAME] = function (slot0_1, slot1)
		local slot4, slot2_1
		slot2_1 = slot1[1]
		slot4 = getProxy(MiniGameProxy):GetHubByGameId(slot2_1).count == 0

		return slot4 and "1/1" or "0/1", not slot4 and function ()
			slot0_1:emit(ActivityMediator.GO_MINI_GAME, slot2_1)
		end or nil
	end,
	[slot0_0.SHOP_BUY] = function (slot0_1, slot1)
		local slot3, slot4, slot8
		slot3 = slot0_1:GetGoodsResCnt(slot1[1])
		slot4 = pg.activity_shop_template[slot1[1]].num_limit
		slot8 = slot4

		return slot4 - slot3 .. "/" .. slot8, not (slot3 == 0) and function ()
			slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
				warp = NewShopsScene.TYPE_ACTIVITY,
				actId = slot0_1.shopId
			})
		end or nil
	end,
	[slot0_0.GO_TASK] = function (slot0_1, slot1, slot2_1)
		local slot3, slot4, slot5, slot6, slot7
		slot3 = function()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, slot2_1)
		end

		slot4 = #slot1
		slot5 = getProxy(TaskProxy)

		while slot4 > 0 do
			slot6 = slot1[slot4]
			slot7 = slot5:getTaskById(slot6)
			slot7 = slot7 or slot5:getFinishTaskById(slot6)

			if slot7 then
				if slot7:getTaskStatus() ~= 2 then
					slot4 = slot4 - 1
				end

				break
			end

			slot4 = slot4 - 1
		end

		return slot4 .. "/" .. #slot1, slot3
	end,
	[slot0_0.MINI_GAME_ACT] = function (slot0, slot1, slot2)
		local slot6, slot4_1
		slot4_1 = slot1[2]
		slot6 = getProxy(MiniGameProxy):GetHubByGameId(slot1[1]).count == 0

		return slot6 and "1/1" or "0/1", not slot6 and function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
				id = slot4_1
			})
		end or nil
	end
}

slot0_0.UpdateTask = function(slot0, slot1, slot2)
	local slot3, slot8, slot4_1, slot9_1
	if not slot0.isLinkActOpen then
		return
	end

	slot3 = slot1 + 1
	slot4_1 = slot0.taskConfig[slot3][1]
	slot8, slot9_1 = slot0_0.taskTypeDic[slot4_1](slot0, slot0.taskConfig[slot3][3], slot0.taskConfig[slot3][4])

	setText(slot2:Find("name"), slot0.taskConfig[slot3][2])
	setText(slot2:Find("count"), slot8)
	setActive(slot2:Find("complete"), slot9_1 == nil)
	setActive(slot2:Find("btn_go"), slot9_1 ~= nil)

	if slot9_1 then
		onButton(slot0, slot2:Find("btn_go"), function ()
			slot9_1()
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildUrJump(slot4_1))
		end)
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateExchangeStatus()
	slot0.uilist:align(#slot0.taskConfig)
	slot0:UpdatePtCount()
	setActive(slot0._btnExchange:Find("red"), slot0.canExchange)
	setGray(slot0._btnExchange, slot0.exchangeState == 3, false)

	slot0._btnExchange:GetComponent("Image").raycastTarget = slot0.exchangeState ~= 3
end

slot0_0.GetGoodsResCnt = function(slot0, slot1)
	return slot0.actShop:GetCommodityById(slot1):GetPurchasableCnt()
end

slot0_0.UpdateExchangeStatus = function(slot0_1)
	slot0_1.ptCount = slot0_1.uptDrop:getOwnedCount()
	slot0_1.restExchange = _.reduce(slot0_1.goodsId, 0, function (slot0, slot1)
		return slot0 + slot0_1.actShop:GetCommodityById(slot1):GetPurchasableCnt()
	end)
	slot0_1.exchangeState = slot0_1.length - slot0_1.restExchange
	slot0_1.curGoods = slot0_1.exchangeState < slot0_1.length and pg.activity_shop_template[slot0_1.goodsId[slot0_1.exchangeState]] or nil
	slot0_1.canExchange = slot0_1.exchangeState < slot0_1.length and slot0_1.curGoods.resource_num <= slot0_1.ptCount
end

slot0_0.UpdatePtCount = function(slot0)
	setText(slot0._ptText, (slot0.exchangeState < slot0.length and slot0.ptCount < slot0.curGoods.resource_num and "<color=red>" or "<color=#3689DE>") .. slot0.ptCount .. "</color>/" .. (slot0.exchangeState == 3 and "--" or slot0.curGoods.resource_num) .. i18n("UrExchange_Pt_charges", slot0.restExchange))
end

slot0_0.OnDestroy = function(slot0)
	eachChild(slot0._tasksTF, function (slot0)
		Destroy(slot0)
	end)
end

slot0_0.IsShowingPopWindow = function(slot0)
	return slot0.isMsgBoxShow
end

slot0_0.ClosePopWindow = function(slot0)
	slot0:closeMsgBox()
end

slot0_0.closeMsgBox = function(slot0)
	slot0.isMsgBoxShow = false

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._msgBox)
	setActive(slot0._msgBox, false)
end

return slot0_0
