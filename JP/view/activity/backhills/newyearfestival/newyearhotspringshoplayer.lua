slot0 = class("NewYearHotSpringShopLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "NewYearHotSpringShopUI"
end

slot0.init = function(slot0)
	slot0.goodsContainer = slot0._tf:Find("Box/Container/Goods")
	slot0.chat = slot0._tf:Find("Box/Bubble")
	slot0.chatAnimator = GetComponent(slot0.chat, typeof(Animator))
	slot0.chatAnimEvent = GetComponent(slot0.chat, typeof(DftAniEvent))
	slot0.chatText = slot0.chat:Find("BubbleText")
	slot0.chatClick = slot0.chat:Find("BubbleClick")

	setActive(slot0.chat, false)
	setLocalScale(slot0.chat, {
		x = 0,
		y = 0
	})
	setActive(slot0.chat, true)

	slot0.msgbox = slot0._tf:Find("Msgbox")

	setActive(slot0.msgbox, false)

	slot0.contentText = slot0.msgbox:Find("window/msg_panel/content"):GetComponent("RichText")
end

slot0.SetShop = function(slot0, slot1)
	slot0.shop = slot1
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("Top/Back"), function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1._tf:Find("Top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.hotspring_shop_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.msgbox:Find("BG"), function ()
		setActive(slot0_1.msgbox, false)
	end)
	onButton(slot0_1, slot0_1.msgbox:Find("window/button_container/Button1"), function ()
		setActive(slot0_1.msgbox, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.chatClick, function ()
		slot0_1:HideChat()
	end)
	onButton(slot0_1, slot0_1._tf:Find("Box/Spine"), function ()
		slot0_1:DisplayChat({
			"hotspring_shop_touch1",
			"hotspring_shop_touch2",
			"hotspring_shop_touch3"
		})
		slot0_1.role:SetActionOnce("touch")
	end)
	slot0_1:ShowEnterMsg()

	slot0_1.role = SpineRole.New()

	slot0_1.role:SetData("mingshi_2")
	slot0_1:LoadingOn()
	slot0_1.role:Load(function ()
		slot0_1.role:SetParent(slot0_1._tf:Find("Box/Spine"))
		slot0_1.role:SetAction("stand")
		slot0_1.role:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				slot0_1.role:SetAction("stand")
			end
		end)
		slot0_1:LoadingOff()
	end, true)
	slot0_1:UpdateView()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.ShowEnterMsg = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING)

	if not slot1 or slot1:isEnd() then
		slot0:DisplayChat({
			"hotspring_shop_end"
		})

		return
	end

	if _.all(_.values(slot0.shop.goods), function (slot0)
		return not slot0:canPurchase()
	end) then
		slot0:DisplayChat({
			"hotspring_shop_finish"
		})

		return
	end

	slot0:DisplayChat({
		"hotspring_shop_enter1",
		"hotspring_shop_enter2"
	})
end

slot0.UpdateView = function(slot0)
	setText(slot0._tf:Find("Top/Ticket/TicketText"), slot0.shop:GetResList()[1]:getOwnedCount())
	slot0:UpdateGoods()
end

slot0.UpdateGoods = function(slot0_1)
	local slot4, slot1_1
	slot1_1 = _.values(slot0_1.shop.goods)

	table.sort(slot1_1, function (slot0, slot1)
		return slot0.id < slot1.id
	end)

	slot4 = slot0_1.goodsContainer

	UIItemList.StaticAlign(slot0_1.goodsContainer, slot4:GetChild(0), #slot1_1, function (slot0, slot1, slot2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot1_1[slot1 + 1]

		setActive(slot2:Find("mask"), not slot3_2:canPurchase())
		updateDrop(slot2:Find("Icon"), slot3_2:getDropInfo())
		onButton(slot0_1, slot2, function ()
			local slot0
			slot0 = slot0_1

			slot0:OnClickCommodity(slot3_2, function (slot0, slot1)
				slot0_1:OnPurchase(slot3_2, slot1)
			end)
		end, SFX_PANEL)
	end)
end

slot0.CheckRes = function(slot0, slot1, slot2)
	if not slot1:canPurchase() then
		slot0:DisplayChat({
			"hotspring_shop_exchanged"
		})

		return false
	end

	if Drop.New({
		type = slot1:getConfig("resource_category"),
		id = slot1:getConfig("resource_type")
	}):getOwnedCount() < slot1:getConfig("resource_num") * slot2 then
		slot0:DisplayChat({
			"hotspring_shop_insufficient"
		})

		return false
	end

	return true
end

slot0.Purchase = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	slot0_1:ShowMsgbox({
		content = i18n("hotspring_shop_exchange", slot1_1:getConfig("resource_num") * slot2_1, slot1_1:getConfig("num") * slot2_1, slot3),
		onYes = function ()
			if slot0_1:CheckRes(slot1_1, slot2_1) then
				slot4_1(slot1_1, slot2_1)
			end
		end
	})
end

slot0.OnClickCommodity = function(slot0, slot1, slot2)
	if not slot0:CheckRes(slot1, 1) then
		return
	end

	slot0:Purchase(slot1, 1, slot1:getDropInfo():getConfig("name"), slot2)
end

slot0.OnPurchase = function(slot0, slot1, slot2)
	slot0:emit(NewYearHotSpringShopMediator.ON_ACT_SHOPPING, slot0.shop.activityId, 1, slot1.id, slot2)
end

slot0.OnShoppingDone = function(slot0)
	slot0:DisplayChat({
		"hotspring_shop_success1",
		"hotspring_shop_success2"
	})
end

slot0.ShowMsgbox = function(slot0_1, slot1_1)
	local slot2
	setActive(slot0_1.msgbox, true)

	slot0_1.contentText.text = slot1_1.content
	slot2 = slot0_1.msgbox

	onButton(slot0_1, slot2:Find("window/button_container/Button2"), function ()
		setActive(slot0_1.msgbox, false)
		existCall(slot1_1.onYes)
	end, SFX_CONFIRM)
end

slot0.DisplayChat = function(slot0_1, slot1_1)
	slot0_1:HideChat()
	onNextTick(function ()
		local slot3, slot2_2
		slot0_1.chatTween = LeanTween.delayedCall(go(slot0_1.chat), 10, System.Action(function ()
			slot0_1:HideChat()
		end)).uniqueId
		slot2_2 = i18n(slot1_1[math.random(#slot1_1)])
		slot3 = slot0_1.chatAnimator

		slot3:ResetTrigger("Shrink")

		slot3 = slot0_1.chatAnimator

		slot3:SetTrigger("Pop")

		slot3 = slot0_1.chatAnimEvent

		slot3:SetTriggerEvent(function ()
			setText(slot0_1.chatText, slot2_2)
		end)
	end)
end

slot0.HideChat = function(slot0)
	if slot0.chatTween then
		slot0.chatAnimator:ResetTrigger("Pop")
		slot0.chatAnimator:SetTrigger("Shrink")
		slot0.chatAnimEvent:SetTriggerEvent(nil)
		LeanTween.cancel(slot0.chatTween)

		slot0.chatTween = nil
	end
end

slot0.LoadingOn = function(slot0)
	if slot0.animating then
		return
	end

	slot0.animating = true

	pg.UIMgr.GetInstance():LoadingOn(false)
end

slot0.LoadingOff = function(slot0)
	if not slot0.animating then
		return
	end

	pg.UIMgr.GetInstance():LoadingOff()

	slot0.animating = false
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0:HideChat()
	slot0.role:Dispose()
	slot0:LoadingOff()
end

return slot0
