slot0 = class("AuctionGameMainEventMsgLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AuctionGameMainEventMsgUI"
end

slot0.init = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot0_1.uiBgBtn
		}
	})
	setText(slot0_1.uiCancelText, i18n("auction_cancel"))
	setText(slot0_1.uiConfirmText, i18n("auction_confirm"))
	onButton(slot0_1, slot0_1.uiBgBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiCancelBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiConfirmBtn, function ()
		existCall(slot0_1.contextData.callback)
		slot0_1:closeView()
	end, SFX_PANEL)
end

slot0.didEnter = function(slot0_1)
	local slot2
	slot2 = pg.auction_event[slot0_1.contextData.eventID]

	setText(slot0_1.uiNameText, slot2.name)
	setText(slot0_1.uiDescText, slot2.describe)
	LoadSpriteAsync(slot2.icon, "", function (slot0)
		if not IsNil(slot0_1.uiIconImage) then
			slot0_1.uiIconImage.sprite = slot0
		end
	end)
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0
