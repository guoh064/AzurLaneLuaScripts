local slot0_0
slot0_0 = class("ItemRecycleConfirmationPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ItemRecycleConfirmationUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.cancelBtn = slot0._tf:Find("window/button_container/cancel")
	slot0.confirmBtn = slot0._tf:Find("window/button_container/confirm")
	slot0.content = slot0._tf:Find("window/single_item_panel/Text")
	slot0.itemTpl = slot0._tf:Find("window/single_item_panel/left")
	slot0.resTpl = slot0._tf:Find("window/single_item_panel/right")
	slot0.itemName = slot0.itemTpl:Find("name_bg/Text"):GetComponent(typeof(Text))
	slot0.resName = slot0.resTpl:Find("name_bg/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("window/top/bg/infomation/title"), i18n("words_information"))
	setText(slot0._tf:Find("window/button_container/cancel/pic"), i18n("word_cancel"))
	setText(slot0._tf:Find("window/button_container/confirm/pic"), i18n("word_ok"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.itemId then
			pg.m02:sendNotification(GAME.SELL_ITEM, {
				items = {
					{
						count = 1,
						id = slot0_1.itemId
					}
				}
			})
		end
	end, SFX_PANEL)
end

slot0_0.SetCallback = function(slot0, slot1, slot2)
	slot0.onShowFunc = slot1
	slot0.onHideFunc = slot2
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.onHideFunc then
		slot0.onHideFunc()
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.itemId = slot1.itemId

	setText(slot0.content, slot1.content)
	slot0:UpdateItem()
	slot0:UpdateResource()

	if slot0.onShowFunc then
		slot0.onShowFunc()
	end
end

slot0_0.UpdateItem = function(slot0)
	slot2 = Drop.Create({
		DROP_TYPE_ITEM,
		slot0.itemId,
		1
	})

	updateDrop(slot0.itemTpl, slot2)

	slot0.itemName.text = shortenString(slot2:getName(), 5)
end

slot0_0.UpdateResource = function(slot0)
	local slot3
	slot3 = Item.New({
		id = slot0.itemId
	}):GetPrice()
	slot3 = slot3 or {
		1,
		0
	}
	slot4 = Drop.Create({
		DROP_TYPE_RESOURCE,
		slot3[1],
		slot3[2]
	})

	updateDrop(slot0.resTpl, slot4)

	slot0.resName.text = shortenString(slot4:getName(), 5)
end

slot0_0.OnDestroy = function(slot0)
	slot0:SetCallback(nil, nil)
end

return slot0_0
