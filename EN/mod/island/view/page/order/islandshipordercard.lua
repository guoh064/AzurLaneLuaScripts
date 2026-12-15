local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("IslandShipOrderCard")
slot1_0 = Color.New(0.2235294117647059, 0.7450980392156863, 1, 1)
slot2_0 = Color.New(0.8274509803921568, 0.8274509803921568, 0.8274509803921568, 1)
slot3_0 = Color.New(0.8588235294117647, 0.8588235294117647, 0.8588235294117647, 1)
slot4_0 = Color.New(1, 0.6823529411764706, 0.13333333333333333, 1)
slot5_0 = Color.New(1, 1, 1, 1)
slot0.EVENT_CD_END = "IslandShipOrderCard.EVENT_CD_END"

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.parent = slot2
	slot0._tf = slot1
	slot0.bgTr = slot1:Find("bg")
	slot0.bgImg = slot1:Find("bg"):GetComponent(typeof(Image))
	slot0.request = slot1:Find("request")
	slot0.exchangeBtn = slot1:Find("refresh")
	slot0.requestCG = GetOrAddComponent(slot0.request, typeof(CanvasGroup))
	slot0.uiRequestList = UIItemList.New(slot1:Find("request"), slot1:Find("request/tpl"))
	slot0.titleTr = slot1:Find("title")
	slot0.titleLineImg = slot1:Find("title/line"):GetComponent(typeof(Image))
	slot0.titleTxt = slot1:Find("title/Text"):GetComponent(typeof(Text))
	slot0.loadingTr = slot1:Find("state_loading")
	slot0.loadingRequest = slot1:Find("loading_request")
	slot0.loadingAward = slot1:Find("loading_award")
	slot0.finishTr = slot1:Find("state_finish")
	slot0.award = slot1:Find("award")
	slot0.uiAwardList = UIItemList.New(slot1:Find("award"), slot1:Find("award/tpl"))
	slot0.lockTr = slot1:Find("state_lock")
	slot0.normalTr = slot1:Find("normal_award")
	slot0.levelLockTr = slot1:Find("state_lock/level")
	slot0.levelLockTxt = slot0.levelLockTr:Find("Text"):GetComponent(typeof(Text))
	slot0.resLockTr = slot1:Find("state_lock/gold")
	slot0.resLockTxt = slot0.resLockTr:Find("content/Text"):GetComponent(typeof(Text))
	slot0.timeTxt = slot1:Find("loading_request/time/content/Text"):GetComponent(typeof(Text))
	slot0.getBtn = slot1:Find("state_finish/get")
	slot0.signTr = slot1:Find("sign")
	slot0.resImg = slot1:Find("state_lock/gold/content/icon")
	slot0.emptyTr = slot1:Find("empty")
	slot0.finishCntTxt = slot1:Find("count"):GetComponent(typeof(Text))

	setText(slot1:Find("loading_award/state/Text"), i18n("island_order_get_label"))
	setText(slot1:Find("normal_award/state/Text"), i18n("island_order_get_label"))
	setText(slot0.getBtn:Find("Text"), i18n("island_order_get_label"))
	setText(slot1:Find("empty/Text"), i18n("island_order_ship_sel_delegate_label"))
	setText(slot0.exchangeBtn:Find("Text"), i18n("island_order_ship_btn_replace"))

	slot0.animator = slot1:GetComponent(typeof(Animation))
	slot0.aniDft = slot1:GetComponent(typeof(DftAniEvent))
end

slot0.Flush = function(slot0, slot1, slot2)
	slot0.slot = slot1

	slot0:FlushMain(slot1, slot2)
	slot0:UpdateTimer(slot1)
end

slot0.FlushMain = function(slot0, slot1, slot2)
	slot0:SwitchMode(slot1, slot2)
	slot0:UpdateRequest(slot1)
	slot0:UpdateAward(slot1)
	slot0:UpdateLockTip(slot1)
	slot0:UpdateTitle(slot1)
	slot0:UpdateFinishCnt(slot1)
end

slot0.UpdateFinishCnt = function(slot0, slot1)
	slot3 = slot1:GetMaxFinishCnt()
	slot0.finishCntTxt.text = i18n("island_order_ship_finish_cnt", slot3 - slot1:GetRealFinishCnt(), slot3)
end

slot0.PlayAniamtion = function(slot0_1, slot1, slot2, slot3_1)
	local slot4
	slot4 = function()
		local slot0
		slot0 = slot0_1.aniDft

		slot0:SetEndEvent(function ()
			slot0_1.aniDft:SetEndEvent(nil)

			if slot3_1 then
				slot3_1()
			end
		end)
	end

	if slot1 == IslandShipOrder.OP_TYPE_UNLOCK then
		slot4()
		slot0_1.animator:Play("anim_island_shiporder_unlock")
	elseif slot1 == IslandShipOrder.OP_TYPE_LOADUP and slot2 then
		slot4()
		slot0_1.animator:Play("anim_island_shiporder_intransit")
	elseif slot1 == IslandShipOrder.OP_TYPE_GET_AWARD then
		slot4()
		slot0_1.animator:Play("anim_island_shiporder_next")
	else
		slot3_1()
	end
end

slot0.PlayFinishAnimation = function(slot0_1, slot1_1, slot2_1)
	local slot3
	if slot1_1 then
		slot3 = Clone(slot0_1.slot)
		slot3.endTime = pg.TimeMgr.GetInstance():GetServerTime() + 10

		slot0_1:FlushMain(slot3, slot0_1.mode)
	end

	slot0_1.aniDft:SetEndEvent(nil)
	slot0_1.aniDft:SetEndEvent(function ()
		slot0_1.aniDft:SetEndEvent(nil)

		if slot1_1 then
			slot0_1:FlushMain(slot0_1.slot, slot0_1.mode)
		end

		if slot2_1 then
			slot2_1()
		end
	end)
	slot0_1.animator:Play("anim_island_shiporder_complete")
end

slot0.SwitchMode = function(slot0, slot1, slot2)
	slot0.mode = slot2

	slot0:UpdateStyle(slot1, slot2)
end

slot0.UpdateTimer = function(slot0, slot1)
	slot0:RemoveTimer()

	if slot1:IsSubmited() and not slot1:IsFinished() then
		slot0:AddTimer(slot1)
	elseif slot1:IsFinished() then
		slot0:PlayFinishAnimation(true)
	end
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.AddTimer = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot1_1:GetEndTime()
	slot0_1.timer = Timer.New(function (slot0, slot1, slot2)
		local slot4
		slot4 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()
		slot0_1.timeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot4)

		if slot4 <= 0 then
			slot0_1:RemoveTimer()
			slot0_1:PlayFinishAnimation(function ()
				slot0_1:Flush(slot1_1, slot0_1.mode)
			end)
		end
	end, 1, -1)

	slot0_1.timer.func()
	slot0_1.timer:Start()
end

slot0.UpdateTitle = function(slot0, slot1)
	if slot1:IsWaiting() then
		slot0.titleTxt.text = i18n("island_order_ship_worktime", pg.TimeMgr.GetInstance():DescCDTime(slot1:GetNeedTime()))
	elseif slot1:IsSubmited() and not slot1:IsFinished() then
		slot0.titleTxt.text = i18n("island_order_ship_working")
	elseif slot1:IsFinished() then
		slot0.titleTxt.text = i18n("island_order_ship_end_work")
	end
end

slot0.UpdateLockTip = function(slot0, slot1)
	slot2 = slot1:GetUnlockLevel()
	slot3 = slot1:GetUnlockGold()
	slot0.levelLockTxt.text = i18n("island_order_ship_unlock_tip")
	slot0.resLockTxt.text = "X" .. slot3.count .. i18n("island_order_ship_unlock_tip_2")

	GetImageSpriteFromAtlasAsync("island/" .. pg.island_item_data_template[slot3.id].icon, "", slot0.resImg)
end

slot0.UpdateAward = function(slot0_1, slot1)
	local slot3_1
	slot3_1 = slot1:GetOrder():GetAwardList()

	slot0_1.uiAwardList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot3_1[slot1 + 1]
			slot4_2 = Drop.New(slot3)

			updateCustomDrop(slot2, Drop.New(slot3))
			onButton(slot0_1.parent, slot2, function ()
				slot0_1.parent:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot4_2
				})
			end)
		end
	end)
	slot0_1.uiAwardList:align(#slot3_1)
end

slot0.UpdateRequest = function(slot0, slot1)
	local slot3_1
	slot3_1 = slot1:GetOrder():GetConsumeList()

	slot0.uiRequestList:make(function (slot0, slot1, slot2)
		local slot4, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			slot4 = Drop.New(slot3_1[slot1 + 1])

			GetImageSpriteFromAtlasAsync("island/" .. (slot4.icon or slot4:getConfig("icon")), "", slot2:Find("icon"))

			slot6 = slot4.state == 1
			slot7 = slot4:getOwnedCount()

			setText(slot2:Find("cnt"), setColorStr(slot7 .. "/" .. slot4.count, (slot4.count <= slot7 or slot6) and "#39beff" or "#f36c6e"))
			setActive(slot2:Find("finish"), slot6)
			setActive(slot2:Find("loaded"), slot6)
			setActive(slot2:Find("loaded_1"), false)
			setActive(slot2:Find("enough"), not slot6 and slot4.count <= slot7)
		end
	end)
	slot0.uiRequestList:align(#slot3_1)
end

slot0.UpdateStyle = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot13
	slot3 = slot1:IsLock()
	slot4 = slot1:IsWaiting()
	slot5 = slot1:IsFinished()
	slot6 = slot1:IsSubmited() and not slot5
	slot7 = slot1:CanUnlock()
	slot8 = slot1:IsEmpty()
	slot9 = slot2 == IslandShipOrderPage.MODE_REQUEST_VIEW
	slot10 = slot2 == IslandShipOrderPage.MODE_AWARD_VIEW
	slot13 = slot6

	setActive(slot0.loadingTr, slot13)

	slot13 = slot6 and slot9

	setActive(slot0.loadingRequest, slot13)

	slot13 = slot6 and slot10

	setActive(slot0.loadingAward, slot13)

	slot13 = slot5 and not slot8

	setActive(slot0.finishTr, slot13)

	slot13 = not slot3 and slot9 and not slot5 and not slot8

	setActive(slot0.request, slot13)
	setActive(slot0.award, (not slot3 and slot10 or slot5) and not slot8)

	slot13 = slot3

	setActive(slot0.lockTr, slot13)

	slot13 = slot4 and slot10 and not slot8

	setActive(slot0.normalTr, slot13)

	slot13 = slot3 and not slot7

	setActive(slot0.levelLockTr, slot13)
	setActive(slot0.resLockTr, slot3 and slot7)

	slot13 = not slot3 and not slot8

	setActive(slot0.titleTr, slot13)

	slot13 = slot8 and slot4

	setActive(slot0.emptyTr, slot13)
	setActive(slot0.exchangeBtn, not slot8 and slot4 and slot9)
	setActive(slot0.finishCntTxt.gameObject, not slot3)

	slot0.requestCG.alpha = slot6 and 0.6 or 1
	slot0.titleTr.sizeDelta = slot4 and Vector2(360, 39) or Vector2(240, 39)

	slot0:UpdateBgColor(slot1)
	slot0:UpdateTitleColor(slot1)
end

slot0.RemoveReloadingTimer = function(slot0)
	if slot0.reloadingTimer then
		slot0.reloadingTimer:Stop()

		slot0.reloadingTimer = nil
	end
end

slot0.UpdateBgColor = function(slot0, slot1)
	local slot2, slot3
	if slot1:IsSubmited() and not slot1:IsFinished() then
		setActive(slot0.bgTr, false)

		return
	end

	setActive(slot0.bgTr, true)

	slot2 = slot0.bgImg
	slot3 = slot1:IsFinished() and slot1_0
	slot2.color = slot3 or slot3_0
end

slot0.UpdateTitleColor = function(slot0, slot1)
	local slot2, slot3
	if slot1:IsFinished() then
		slot0.titleLineImg.color = slot1_0
	elseif slot1:IsSubmited() and not slot1:IsFinished() then
		slot0.titleLineImg.color = slot4_0
	elseif slot1:IsWaiting() then
		slot0.titleLineImg.color = slot2_0
	end

	slot2 = slot0.titleTxt
	slot3 = slot1:IsWaiting() and slot2_0
	slot2.color = slot3 or slot5_0
end

slot0.Dispose = function(slot0)
	slot0:RemoveTimer()
	slot0:RemoveReloadingTimer()
	slot0.aniDft:SetEndEvent(nil)
end

return slot0
