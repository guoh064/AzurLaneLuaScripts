local slot0_0
slot0_0 = class("CryptolaliaPurchaseWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CryptolaliaPurchaseWindowui"
end

slot0_0.OnLoaded = function(slot0)
	slot0.icon = slot0._tf:Find("window/cover/icon"):GetComponent(typeof(Image))
	slot0.signature = slot0._tf:Find("window/cover/signature"):GetComponent(typeof(Image))
	slot0.name = slot0._tf:Find("window/cover/name"):GetComponent(typeof(Text))
	slot0.shipname = slot0._tf:Find("window/cover/shipname"):GetComponent(typeof(Text))
	slot0.gemToggle = slot0._tf:Find("window/gem")
	slot0.ticketToggle = slot0._tf:Find("window/ticket")
	slot0.gemCntTxt = slot0.gemToggle:Find("Text"):GetComponent(typeof(Text))
	slot0.ticketCntTxt = slot0.ticketToggle:Find("Text"):GetComponent(typeof(Text))
	slot0.exchangeBtn = slot0._tf:Find("exchange")

	setText(slot0.gemToggle:Find("title"), i18n("cryptolalia_use_gem_title"))
	setText(slot0.ticketToggle:Find("title"), i18n("cryptolalia_use_ticket_title"))
	setText(slot0.exchangeBtn:Find("Text"), i18n("cryptolalia_exchange"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.costType = Cryptolalia.COST_TYPE_GEM

	onToggle(slot0_1, slot0_1.gemToggle, function (slot0)
		if slot0 then
			slot0_1.costType = Cryptolalia.COST_TYPE_GEM
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.ticketToggle, function (slot0)
		if slot0 then
			slot0_1.costType = Cryptolalia.COST_TYPE_TICKET
		end
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot7, slot8
	slot0_0.super.Show(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	triggerToggle(slot0_1.gemToggle, true)

	slot0_1.name.text = slot1_1:GetName()
	slot0_1.shipname.text = slot1_1:GetShipName()

	LoadSpriteAtlasAsync("CryptolaliaShip/" .. slot1_1:GetShipGroupId(), "cd", function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.icon.sprite = slot0

		slot0_1.icon:SetNativeSize()
	end)
	onButton(slot0_1, slot0_1.exchangeBtn, function ()
		if not slot0_1.costType then
			return
		end

		slot0_1:emit(CryptolaliaMediator.UNLOCK, slot1_1.id, slot0_1.costType)
	end, SFX_PANEL)

	slot3 = slot1_1:GetCost(Cryptolalia.COST_TYPE_GEM)
	slot4 = getProxy(PlayerProxy):getRawData()
	slot5 = slot4:getResource(slot3.id)
	slot0_1.gemCntTxt.text = setColorStr(slot5, slot5 < slot3.count and COLOR_RED or COLOR_GREEN) .. setColorStr("/" .. slot3.count, "#AFAFAF")
	slot7 = slot1_1:GetCost(Cryptolalia.COST_TYPE_TICKET)
	slot8 = slot4:getResource(slot7.id)
	slot0_1.ticketCntTxt.text = setColorStr(slot8, slot8 < slot7.count and COLOR_RED or COLOR_GREEN) .. setColorStr("/" .. slot7.count, "#AFAFAF")

	triggerToggle(slot0_1.ticketToggle, true)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0.exited = true
end

return slot0_0
