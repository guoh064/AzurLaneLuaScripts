local slot0_0
slot0_0 = class("AuctionGamePlayerPanel", import("view.base.BasePanel"))
slot0_0.REFRESH_CURRENCY = "AuctionGamePlayerPanel::REFRESH_CURRENCY"

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6, slot9
	onButton(slot0_1, slot0_1.uiDisplayBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameNameCardLayer,
			mediator = AuctionGameNameCardMediator
		}))
	end, SFX_PANEL)

	slot1 = getProxy(PlayerProxy)
	slot2 = getProxy(PlayerProxy)
	slot2 = slot2:getRawData()

	setText(slot0_1.uiNameText, slot2.name)

	slot4 = getProxy(BayProxy)
	slot4 = slot4:GetShipPhantom(slot2:GetShipPhantomMarks()[1])

	GetImageSpriteFromAtlasAsync("SquareIcon/" .. slot4:getPainting(), "", slot0_1.uiIconTf)

	slot5 = getProxy(ActivityProxy)
	slot6 = slot5:getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME)
	slot9 = Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot6:getConfig("config_client").itemID
	})

	LoadSpriteAsync(slot9:getIcon(), "", function (slot0)
		if not IsNil(slot0_1.uiCurrencyIcon) then
			slot0_1.uiCurrencyIcon.sprite = slot0
		end
	end)
end

slot0_0.didEnter = function(slot0)
	slot0:RefreshCurrency()

	slot0.eventIDList = {
		slot0:bind(slot0_0.REFRESH_CURRENCY, handler(slot0, slot0.RefreshCurrency))
	}
end

slot0_0.RefreshCurrency = function(slot0)
	setText(slot0.uiCntText, StringHelper.ForamtNumberK(AuctionGameTools.GetCurrencyCnt()))
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.eventIDList) do
		slot0:disconnect(slot5)
	end

	slot0.eventIDList = nil

	slot0:detach()
end

return slot0_0
