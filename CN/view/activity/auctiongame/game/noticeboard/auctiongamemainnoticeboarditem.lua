local slot0_0
slot0_0 = class("AuctionGameMainNoticeBoardItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiEventBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameMainEventMsgLayer,
			mediator = AuctionGameMainEventMsgMediator,
			data = {
				eventID = slot0_1.data.eventID
			}
		}))
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2
	slot0_1.data = slot1

	if slot1 == nil then
		return
	end

	setText(slot0_1.uiBidText, StringHelper.ForamtNumber(slot1.bidValue or 0))

	slot2 = slot1.eventID

	if slot2 ~= nil then
		LoadSpriteAsync(pg.auction_event[slot2].icon, "", function (slot0)
			if not IsNil(slot0_1.uiEventImage) then
				slot0_1.uiEventImage.sprite = slot0
			end
		end)
	end
end

slot0_0.willExit = function(slot0)
	slot0:detach()
	Object.Destroy(slot0._go)
end

return slot0_0
