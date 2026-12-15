local slot0_0
slot0_0 = class("AuctionGameEntranceLocationItem", import("view.base.BasePanel"))
slot0_0.SELECTED_LOCATION = "AuctionGameEntranceLocationItem::SELECTED_LOCAITON"

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2
	slot0.id = slot3

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	setText(slot0_1.uiUnselectedLockText, i18n("auction_not_enough_assets", StringHelper.ForamtNumberK(pg.auction_session[slot0_1.id].threshold)))
	onButton(slot0_1, slot0_1.uiButton, function ()
		if pg.auction_session[slot0_1.id].threshold <= AuctionGameTools.GetCurrencyCnt() == false then
			return
		end

		getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME):SetLocationTip(slot0_1.id)
		slot0_1:emit(AuctionGameEntranceLocationItem.SELECTED_LOCATION, slot0_1.id)
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0, slot1)
	getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME):SetLocationTip(slot1)
	slot0:RefreshState()
	slot0:SetSelected(slot1 == slot0.id)
end

slot0_0.SetSelected = function(slot0, slot1)
	setActive(slot0.uiSelectedGo, slot1)
	setActive(slot0.uiUnselectedGo, not slot1)

	if pg.auction_session[slot0.id].threshold <= AuctionGameTools.GetCurrencyCnt() then
		setActive(slot0.uiUnlockImage, slot1)
		setActive(slot0.uiLockImage, not slot1)
	else
		setActive(slot0.uiUnlockImage, false)
		setActive(slot0.uiLockImage, false)
	end
end

slot0_0.RefreshState = function(slot0)
	local slot2
	slot2 = pg.auction_session[slot0.id].threshold <= AuctionGameTools.GetCurrencyCnt()

	setActive(slot0.uiUnselectedLockGo, not slot2)
	setActive(slot0.uiSelectedLockGo, not slot2)
	setActive(slot0.uiSelectedUnLockGo, slot2)
	slot0:RefreshTip()
end

slot0_0.RefreshTip = function(slot0)
	setActive(slot0.uiTipGo, getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME):GetLocationTip(slot0.id))
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
