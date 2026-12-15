local slot0_0
slot0_0 = class("IslandOrderDescPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandOrderDescUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.infoPanel = slot0._tf:Find("info")
	slot0.nameTxt = slot0._tf:Find("info/name/Text"):GetComponent(typeof(Text))
	slot0.consumeUIList = UIItemList.New(slot0._tf:Find("info/subtitle_item/list"), slot0._tf:Find("info/subtitle_item/list/tpl"))
	slot0.awardUIList = UIItemList.New(slot0._tf:Find("info/subtitle_reward/list"), slot0._tf:Find("info/subtitle_reward/list/tpl"))
	slot0.submitBtn = slot0._tf:Find("info/btns/submit")
	slot0.submitBtnMark = slot0._tf:Find("info/btns/submit/mask")
	slot0.replaceBtn = slot0._tf:Find("info/btns/cancel")
	slot0.speedUpBtn = slot0._tf:Find("loading/submit")
	slot0.loadingPanel = slot0._tf:Find("loading")
	slot0.loadingTimeTxt = slot0.loadingPanel:Find("Text/time"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("info/btns/cancel/Text"), i18n("island_word_turndown"))
	setText(slot0._tf:Find("info/btns/submit/Text"), i18n("island_word_sbumit"))
	setText(slot0._tf:Find("loading/Text"), i18n("island_order_cd_tip"))
	setText(slot0._tf:Find("loading/submit/Text"), i18n("island_word_speedup"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.replaceBtn, function ()
		slot0_1:emit(IslandMediator.ON_REPLACE_ORDER, slot0_1.slot.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.submitBtn, function ()
		local slot1, slot2
		slot1, slot2 = getProxy(IslandProxy):GetIsland():GetOrderAgency():CanSubmitOrder()

		if not slot1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_submit_order_cd_tip", pg.TimeMgr.GetInstance():DescCDTime(slot2 - pg.TimeMgr.GetInstance():GetServerTime())))

			return
		end

		slot0_1:emit(IslandMediator.ON_SUBMIT_ORDER, slot0_1.slot.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.speedUpBtn, function ()
		slot0_1:OpenPage(IslandTicketUsePage, IslandUseTicketCommand.TYPES.ORDER_CD, slot0_1.slot.id)
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SUBMIT_ORDER_DONE, slot0.OnSubmitOrder)
	slot0:AddListener(GAME.ISLAND_REPLACE_ORDER_DONE, slot0.OnReplaceOrder)
	slot0:AddListener(IslandOrderAgency.GEN_NEW_ORDER, slot0.OnGenNewOrder)
	slot0:AddListener(IslandOrderAgency.UDPATE_ORDER, slot0.OnFlushOrder)
	slot0:AddListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SUBMIT_ORDER_DONE, slot0.OnSubmitOrder)
	slot0:RemoveListener(GAME.ISLAND_REPLACE_ORDER_DONE, slot0.OnReplaceOrder)
	slot0:RemoveListener(IslandOrderAgency.GEN_NEW_ORDER, slot0.OnGenNewOrder)
	slot0:RemoveListener(IslandOrderAgency.UDPATE_ORDER, slot0.OnFlushOrder)
	slot0:RemoveListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
end

slot0_0.OnSubmitOrder = function(slot0, slot1)
	slot0:Flush(getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot1.slotId))
end

slot0_0.OnReplaceOrder = function(slot0, slot1)
	slot0:Flush(getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot1.slotId))
end

slot0_0.OnFlushOrder = function(slot0, slot1)
	slot0:TryFlushOrderInfo(slot1.slotId)
end

slot0_0.OnUseTicketDone = function(slot0, slot1)
	if slot1.type == IslandUseTicketCommand.TYPES.ORDER_CD then
		slot0:TryFlushOrderInfo(slot1.id)
	end
end

slot0_0.OnGenNewOrder = function(slot0, slot1)
	slot0:TryFlushOrderInfo(slot1.slotId)
end

slot0_0.TryFlushOrderInfo = function(slot0, slot1)
	local slot2
	slot2 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot1)

	if not slot0.slot then
		return
	end

	if slot0.slot.id ~= slot2.id then
		return
	end

	slot0:Flush(slot2)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:Flush(slot1)
end

slot0_0.Flush = function(slot0, slot1)
	slot0.slot = slot1

	if not slot1 or slot1:IsEmpty() then
		slot0:Hide()

		return
	end

	slot2 = slot1:IsLoading()

	setActive(slot0.infoPanel, not slot2)
	setActive(slot0.loadingPanel, slot2)
	slot0:RemoveSubmitCdTimer()
	slot0:RemoveLoadingTimer()
	slot0:RemoveDisappearTimer()

	if slot2 then
		slot0:FlushLoadingPanel(slot1)
	else
		slot0:FlusInfoPanel(slot1)
	end

	if slot1:GetOrder():IsUrgency() then
		slot0:AddDisappearTimer(slot1)
	end
end

slot0_0.AddDisappearTimer = function(slot0_1, slot1)
	local slot2_1
	slot0_1:RemoveDisappearTimer()

	slot2_1 = slot1:GetDisappearTime()

	if slot2_1 <= pg.TimeMgr.GetInstance():GetServerTime() then
		slot0_1:Hide()

		return
	end

	slot0_1.disappearTimer = Timer.New(function ()
		if slot2_1 - pg.TimeMgr.GetInstance():GetServerTime() < 0 then
			slot0_1:Hide()
		end
	end, 1, -1)

	slot0_1.disappearTimer.func()
	slot0_1.disappearTimer:Start()
end

slot0_0.RemoveDisappearTimer = function(slot0)
	if slot0.disappearTimer then
		slot0.disappearTimer:Stop()

		slot0.disappearTimer = nil
	end
end

slot0_0.FlushLoadingPanel = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = function()
		slot0_1.loadingTimeTxt.text = ""

		slot0_1:Flush(slot1_1)
	end

	slot3_1 = slot1_1:GetCanSubmitTime()

	if slot3_1 <= pg.TimeMgr.GetInstance():GetServerTime() then
		slot2_1()

		return
	end

	slot0_1.loadingTimer = Timer.New(function ()
		local slot1
		slot1 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()
		slot0_1.loadingTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)

		if slot1 < 0 then
			slot0_1:RemoveLoadingTimer()
			slot2_1()
		end
	end, 1, -1)

	slot0_1.loadingTimer:Start()
	slot0_1.loadingTimer.func()
end

slot0_0.RemoveLoadingTimer = function(slot0)
	if slot0.loadingTimer then
		slot0.loadingTimer:Stop()

		slot0.loadingTimer = nil
	end
end

slot0_0.FlusInfoPanel = function(slot0_1, slot1)
	local slot2, slot4, slot5_1, slot6_1
	slot2 = slot1:GetOrder()

	slot0_1:FlushAwards(slot2)
	slot0_1:FlushConsume(slot2)
	setActive(slot0_1.replaceBtn, not slot2:IsUrgency())

	slot0_1.nameTxt.text = slot2:GetRoleName()
	slot4, slot5_1 = getProxy(IslandProxy):GetIsland():GetOrderAgency():CanSubmitOrder()

	setActive(slot0_1.submitBtnMark, not slot2:CanFinish())

	if slot4 then
		slot0_1:SetMaskFillAmount(slot0_1.submitBtnMark, 1)

		return
	end

	slot6_1 = pg.island_set.order_complete_refresh_time.key_value_int
	slot0_1.submitTimer = Timer.New(function ()
		local slot1
		slot1 = (slot5_1 - pg.TimeMgr.GetInstance():GetServerTime()) / slot6_1

		slot0_1:SetMaskFillAmount(slot0_1.submitBtnMark, 1 - slot1)

		if slot1 <= 0 then
			slot0_1:RemoveSubmitCdTimer()
		end
	end, 1, -1)

	slot0_1.submitTimer:Start()
	slot0_1.submitTimer.func()
end

slot0_0.SetMaskFillAmount = function(slot0, slot1, slot2)
	slot1:GetComponent(typeof(RectMask2D)).padding = Vector4(slot1.sizeDelta.x * slot2, 0, 0, 0)
end

slot0_0.FlushAwards = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1:GetDisplayAwards()

	slot0_1.awardUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1]

			updateCustomDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot3_2
				})
			end)
		end
	end)
	slot0_1.awardUIList:align(#slot2_1)
end

slot0_0.FlushConsume = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1:GetConsume()

	slot0_1.consumeUIList:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2_1[slot1 + 1]
			slot4_2 = {
				count = 0,
				type = slot3.type,
				id = slot3.id
			}

			updateCustomDrop(slot2:Find("tpl"), slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot4_2
				})
			end)
			setText(slot2:Find("Text"), slot4_2.cfg.name)

			slot5 = Drop.New({
				type = slot4_2.type,
				id = slot4_2.id
			}):getOwnedCount()
			slot6 = slot3.count <= slot5

			if slot6 then
				setText(slot2:Find("count"), slot5 .. "/" .. slot3.count)
			else
				setText(slot2:Find("count"), setColorStr(slot5, COLOR_RED) .. "/" .. slot3.count)
			end

			setActive(slot2:Find("finish"), slot6)
			setActive(slot2:Find("line"), slot1 + 1 ~= #slot2_1)
		end
	end)
	slot0_1.consumeUIList:align(#slot2_1)
end

slot0_0.RemoveSubmitCdTimer = function(slot0)
	if slot0.submitTimer then
		slot0.submitTimer:Stop()

		slot0.submitTimer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveSubmitCdTimer()
	slot0:RemoveLoadingTimer()
	slot0:RemoveDisappearTimer()
end

return slot0_0
