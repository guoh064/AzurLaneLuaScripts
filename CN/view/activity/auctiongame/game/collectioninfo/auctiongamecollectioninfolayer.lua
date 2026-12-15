slot0 = class("AuctionGameCollectionInfoLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AuctionGameCollectionInfoUI"
end

slot0.init = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot0_1.uiBgBtn
		}
	})
	setText(slot0_1.uiCancelText, i18n("auction_cancel"))
	setText(slot0_1.uiConfirmText, i18n("auction_confirm"))
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiBgBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiCancelBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiConfirmBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
end

slot0.didEnter = function(slot0)
	slot0.auctionGameCollectionItem = AuctionGameCollectionItem.New(slot0.uiItemTf, slot0)

	slot0.auctionGameCollectionItem:didEnter(slot0.contextData.id)
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0.auctionGameCollectionItem:willExit()

	slot0.auctionGameCollectionItem = nil
end

return slot0
