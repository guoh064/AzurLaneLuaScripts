local slot0_0
slot0_0 = class("MailOverflowWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MailOverflowMsgboxUI"
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.closeBtn = slot0_1._tf:Find("adapt/window_overflow/top/btnBack")

	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1._window_overflow = slot0_1._tf:Find("adapt/window_overflow")
	slot0_1.titleTips = slot0_1._window_overflow:Find("top/bg/infomation/title")
	slot0_1._itemConfireText = slot0_1._window_overflow:Find("content")
	slot0_1._confireLabel = slot0_1._window_overflow:Find("desc/label1")
	slot0_1._confireInput = slot0_1._window_overflow:Find("desc/InputField")
	slot0_1._overflowtitleTips = slot0_1._window_overflow:Find("top/bg/infomation/title")
	slot0_1.PlaceholderText = slot0_1._confireInput:Find("Placeholder")
	slot0_1._overflowcancelButton = slot0_1._window_overflow:Find("button_container/btn_not")
	slot0_1._overflowconfirmButton = slot0_1._window_overflow:Find("button_container/btn_ok")
	slot0_1.item = slot0_1._window_overflow:Find("item")
	slot0_1.items = slot0_1._window_overflow:Find("items")
	slot0_1.itemList = UIItemList.New(slot0_1.items, slot0_1.item)

	setText(slot0_1._overflowcancelButton:Find("Text"), i18n("mail_box_cancel"))
	setText(slot0_1._overflowconfirmButton:Find("Text"), i18n("mail_box_confirm"))
	setText(slot0_1.titleTips, i18n("mail_boxtitle_information"))
	setText(slot0_1.PlaceholderText, i18n("mail_search"))
end

slot0_0.Updatelayout = function(slot0)
	if not slot0.key then
		slot0.key = math.random(100000, 999999)

		setText(slot0._confireLabel, i18n("mail_storeroom_max_2", slot0.key))
	else
		setText(slot0._confireLabel, "")
	end
end

slot0_0.showConformMsgBox = function(slot0_1, slot1_1)
	setText(slot0_1._itemConfireText, slot1_1.content)

	slot0_1.key = nil

	slot0_1:Updatelayout()
	onButton(slot0_1, slot0_1._overflowcancelButton, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._overflowconfirmButton, function ()
		if slot0_1.key and slot0_1.key ~= tonumber(getInputText(slot0_1._confireInput)) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mail_input_erro"))

			return
		end

		slot0_1:Hide()

		if slot1_1.onYes then
			slot1_1.onYes()
		end
	end, SFX_PANEL)
	setActive(slot0_1.item, false)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("IconTpl")
			slot4 = slot1_1.dropList[slot1 + 1]

			updateDrop(slot3, {
				type = slot4.type,
				id = slot4.id,
				count = slot4.count
			})
		end
	end)
	slot0_1.itemList:align(#slot1_1.dropList)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:showConformMsgBox(slot1)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
	setInputText(slot0._confireInput, "")
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
