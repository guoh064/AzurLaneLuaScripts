slot0 = class("AuctionGameMainEventLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AuctionGameMainEventUI"
end

slot0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBgBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiOkBtn, function ()
		local slot0
		slot0 = getProxy(AuctionGameProxy)

		if slot0:GetPersonalEventSelectedID() ~= 0 then
			return
		end

		if slot0_1.selectedID == 0 then
			return
		end

		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildAuctionChooseEvent(slot0:GetAuctionID(), slot0:GetRound(), pg.gameset.auction_event_choose_time.key_value - (slot0:GetTimestamp() - pg.TimeMgr.GetInstance():GetServerTime()), slot0_1.selectedID))
		slot0_1:emit(AuctionGameMainEventMediator.EVENT_SELECTED_ID, slot0_1.selectedID)
	end, SFX_CONFIRM)

	slot0_1.eventItemList = {}
end

slot0.didEnter = function(slot0)
	local slot1
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(AuctionGameConst.SOUND_EFFECT.EXPAND_POPUP)

	slot6 = slot0.uiBg

	slot0:OverlayPanel(slot0._tf, {
		pbList = {
			slot6
		}
	})

	slot1 = getProxy(AuctionGameProxy)

	for slot6, slot7 in ipairs(slot1:GetPersonalEventList()) do
		slot0.eventItemList[slot6] = AuctionGameMainEventItem.New(slot0[string.format("uiEventItemTf%s", slot6)], slot0)

		slot0.eventItemList[slot6]:didEnter(slot7)
	end

	slot0:OnSelectedID(_, slot1:GetPersonalEventSelectedID())

	slot0.eventList = {
		slot0:bind(AuctionGameMainEventItem.AUCTION_GAME_SELECTED_EVENT, handler(slot0, slot0.OnSelectedID))
	}
end

slot0.OnSelectedID = function(slot0, slot1, slot2)
	slot0.selectedID = slot2

	for slot6, slot7 in ipairs(slot0.eventItemList) do
		slot7:SetSelected(slot2)
	end

	slot0:RefreshOkBtn()
end

slot0.RefreshOkBtn = function(slot0)
	if getProxy(AuctionGameProxy):GetPersonalEventSelectedID() ~= 0 then
		return
	end
end

slot0.willExit = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(AuctionGameConst.SOUND_EFFECT.COLLAPSE_POPUP)
	slot0:UnOverlayPanel(slot0._tf)

	for slot4, slot5 in ipairs(slot0.eventList) do
		slot0:disconnect(slot5)
	end

	slot0.eventList = nil

	for slot4, slot5 in ipairs(slot0.eventItemList) do
		slot5:willExit()
	end

	slot0.eventItemList = nil
end

return slot0
