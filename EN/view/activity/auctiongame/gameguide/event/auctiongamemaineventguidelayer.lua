local slot0_0
AuctionGameMainEventLayer = import("view.activity.AuctionGame.game.event.AuctionGameMainEventLayer")
slot0_0 = class("AuctionGameMainEventGuideLayer", AuctionGameMainEventLayer)

slot0_0.init = function(slot0_1)
	slot0_0.super.init(slot0_1)
	onButton(slot0_1, slot0_1.uiBgBtn, function ()
		if getProxy(AuctionGameProxy):GetPersonalEventSelectedID() ~= 0 then
			slot0_1:closeView()
		end
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiOkBtn, function ()
		if getProxy(AuctionGameProxy):GetPersonalEventSelectedID() ~= 0 then
			return
		end

		if slot0_1.selectedID == 0 then
			return
		end

		AuctionGameTools.GuideSelectedEvent(slot0_1.selectedID)
	end, SFX_CONFIRM)
end

return slot0_0
