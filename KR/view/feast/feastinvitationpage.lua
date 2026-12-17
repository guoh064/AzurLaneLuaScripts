local slot0_0, slot1_0
slot0_0 = class("FeastInvitationPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "FeastInvitationUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("return")
	slot0.scrollrect = slot0._tf:Find("left/scrollrect")
	slot0.uilist = UIItemList.New(slot0._tf:Find("left/scrollrect/conent"), slot0._tf:Find("left/scrollrect/conent/tpl"))
	slot0.resTicketTr = slot0._tf:Find("res/ticket")
	slot0.resGiftTr = slot0._tf:Find("res/gift")
	slot0.resTicket = slot0._tf:Find("res/ticket/Text"):GetComponent(typeof(Text))
	slot0.resGift = slot0._tf:Find("res/gift/Text"):GetComponent(typeof(Text))
	slot0.ticketTr = slot0._tf:Find("main/ticket")
	slot0.ticketMarkTr = slot0._tf:Find("main/ticket/finish")
	slot0.giftTr = slot0._tf:Find("main/gift")
	slot0.giftImg = slot0.giftTr:Find("icon"):GetComponent(typeof(Image))
	slot0.giftMarkTr = slot0._tf:Find("main/gift/finish")
	slot0.ticketTxt = slot0.ticketTr:Find("make/Text"):GetComponent(typeof(Text))

	setText(slot0.giftTr:Find("make/Text"), i18n("feast_label_give_gift"))
	setText(slot0.ticketTr:Find("finish/frame/label"), i18n("feast_label_give_invitation_finish"))
	setText(slot0.giftTr:Find("finish/frame/label"), i18n("feast_label_give_gift_finish"))

	slot0.painting = slot0._tf:Find("main/painting"):GetComponent(typeof(Image))
	slot0.puzzlePage = FeastMakeTicketPage.New(slot0._tf, slot0.event)
	slot0.giveTicketPage = FeastGiveTicketPage.New(slot0._tf, slot0.event)
	slot0.giveGiftPage = FeastGiveGiftPage.New(slot0._tf, slot0.event)
	slot0.resWindow = FeastResWindow.New(slot0._tf, slot0.event)
	slot0.homeBtn = slot0._tf:Find("home")
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:bind(FeastScene.ON_SKIP_GIVE_GIFT, function (slot0, slot1)
		slot0_1.giveTicketPage:ExecuteAction("Show", slot1)
	end)
	slot0_1:bind(FeastScene.ON_MAKE_TICKET, function (slot0)
		slot0_1:OnFlush()
		slot0_1:UpdateRes()
	end)
	slot0_1:bind(FeastScene.ON_GOT_TICKET, function (slot0)
		slot0_1:OnFlush()
	end)
	slot0_1:bind(FeastScene.ON_GOT_GIFT, function (slot0)
		slot0_1:OnFlush()
		slot0_1:UpdateRes()
	end)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
end

slot0_0.OnFlush = function(slot0)
	if slot0.feastShip then
		slot0:UpdateMain(slot0.feastShip)
	end

	slot0:UpdateFeastShips(getProxy(FeastProxy):getRawData():GetInvitedFeastShipList())
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
	slot0:UpdateFeastShips(getProxy(FeastProxy):getRawData():GetInvitedFeastShipList())
	slot0:UpdateRes()
	triggerToggle(slot0.toggles[1], true)
	scrollTo(slot0.scrollrect, 0, 1)
end

slot0_0.UpdateRes = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = getProxy(FeastProxy)
	slot1_1, slot2_1 = slot1_1:GetConsumeList()
	slot3 = getProxy(ActivityProxy)
	slot3 = slot3:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)
	slot0_1.ticketCnt = slot3:getVitemNumber(slot1_1)
	slot0_1.giftCnt = slot3:getVitemNumber(slot2_1)
	slot0_1.resTicket.text = slot0_1.ticketCnt
	slot0_1.resGift.text = slot0_1.giftCnt

	onButton(slot0_1, slot0_1.resTicketTr, function ()
		slot0_1.resWindow:ExecuteAction("Show", slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resGiftTr, function ()
		slot0_1.resWindow:ExecuteAction("Show", slot2_1)
	end, SFX_PANEL)
end

slot0_0.UpdateFeastShips = function(slot0_1, slot1_1)
	slot0_1.toggles = {}

	slot0_1.uilist:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			LoadSpriteAsync("FeastIcon/" .. slot3_2:GetPrefab(), "", function (slot0)
				local slot1
				slot1 = slot2_2:Find("icon"):GetComponent(typeof(Image))
				slot1.sprite = slot0

				slot1:SetNativeSize()
			end)
			setActive(slot2_2:Find("finish"), slot3_2:GotGift() and slot3_2:GotTicket())
			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1:UpdateMain(slot3_2)
				end
			end, SFX_PANEL)
			table.insert(slot0_1.toggles, slot2_2)
		end
	end)
	slot0_1.uilist:align(#slot1_1)
end

slot1_0 = {
	[0] = i18n("feast_label_make_invitation"),
	i18n("feast_label_give_invitation")
}

slot0_0.UpdateMain = function(slot0_1, slot1_1)
	local slot2
	setActive(slot0_1.ticketMarkTr, slot1_1:GotTicket())
	setActive(slot0_1.giftMarkTr, slot1_1:GotGift())

	slot0_1.ticketTxt.text = slot1_0[slot1_1:GetInvitationState()]
	slot2 = slot1_1:GetPrefab()

	LoadSpriteAsync("FeastPainting/" .. slot2, "", function (slot0)
		slot0_1.painting.sprite = slot0

		slot0_1.painting:SetNativeSize()
	end)
	LoadSpriteAsync("FeastCharGift/" .. slot2, "", function (slot0)
		slot0_1.giftImg.sprite = slot0

		slot0_1.giftImg:SetNativeSize()
	end)
	onButton(slot0_1, slot0_1.ticketTr, function ()
		if slot1_1:HasTicket() then
			slot0_1.giveTicketPage:ExecuteAction("Show", slot1_1)
		elseif not slot1_1:GotTicket() then
			if slot0_1.ticketCnt <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("feast_no_invitation"))

				return
			end

			slot0_1.puzzlePage:ExecuteAction("Show", slot1_1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.giftTr, function ()
		if not slot1_1:GotTicket() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("feast_cant_give_gift_tip"))

			return
		end

		if slot0_1.giftCnt <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("feast_no_gift"))

			return
		end

		if not slot1_1:GotGift() then
			slot0_1.giveGiftPage:ExecuteAction("Show", slot1_1)
		end
	end, SFX_PANEL)

	slot0_1.feastShip = slot1_1
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.puzzlePage and slot0.puzzlePage:GetLoaded() and slot0.puzzlePage:isShowing() then
		slot0.puzzlePage:Hide()
	end

	if slot0.giveTicketPage and slot0.giveTicketPage:GetLoaded() and slot0.giveTicketPage:isShowing() then
		slot0.giveTicketPage:Hide()
	end

	if slot0.giveGiftPage and slot0.giveGiftPage:GetLoaded() and slot0.giveGiftPage:isShowing() then
		slot0.giveGiftPage:Hide()
	end

	if slot0.resWindow and slot0.resWindow:GetLoaded() and slot0.resWindow:isShowing() then
		slot0.resWindow:Hide()
	end

	slot0_0.super.Hide(slot0)

	slot0.feastShip = nil
end

slot0_0.onBackPressed = function(slot0)
	if slot0.puzzlePage and slot0.puzzlePage:GetLoaded() and slot0.puzzlePage:isShowing() then
		slot0.puzzlePage:Hide()

		return
	end

	if slot0.giveTicketPage and slot0.giveTicketPage:GetLoaded() and slot0.giveTicketPage:isShowing() then
		if not slot0.giveTicketPage:CanInterAction() then
			return
		end

		slot0.giveTicketPage:Hide()

		return
	end

	if slot0.giveGiftPage and slot0.giveGiftPage:GetLoaded() and slot0.giveGiftPage:isShowing() then
		if not slot0.giveGiftPage:CanInterAction() then
			return
		end

		slot0.giveGiftPage:Hide()

		return
	end

	if slot0.resWindow and slot0.resWindow:GetLoaded() and slot0.resWindow:isShowing() then
		slot0.resWindow:Hide()

		return
	end

	if slot0:isShowing() then
		slot0:Hide()
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.puzzlePage then
		slot0.puzzlePage:Destroy()

		slot0.puzzlePage = nil
	end

	if slot0.giveTicketPage then
		slot0.giveTicketPage:Destroy()

		slot0.giveTicketPage = nil
	end

	if slot0.giveGiftPage then
		slot0.giveGiftPage:Destroy()

		slot0.giveGiftPage = nil
	end

	if slot0.resWindow then
		slot0.resWindow:Destroy()

		slot0.resWindow = nil
	end

	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
