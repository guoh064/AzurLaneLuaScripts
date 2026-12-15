local slot0_0
slot0_0 = class("SkinCouponMsgBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SkinCouponMsgBoxUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.cancelBtn = slot0._tf:Find("window/button_container/cancel")
	slot0.confirmBtn = slot0._tf:Find("window/button_container/confirm")
	slot0.label1 = slot0._tf:Find("window/frame/Text"):GetComponent(typeof(Text))
	slot0.leftItemTr = slot0._tf:Find("window/frame/left")
	slot0.nameTxt = slot0.leftItemTr:Find("name_bg/Text"):GetComponent(typeof(Text))

	setText(slot0.cancelBtn:Find("pic"), i18n("msgbox_text_cancel"))
	setText(slot0.confirmBtn:Find("pic"), i18n("msgbox_text_confirm"))
	setText(slot0._tf:Find("window/top/bg/infomation/title"), i18n("words_information"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.settings = slot1

	slot0:UpdateItem(slot1)
	slot0:RegisterBtn(slot1)
	slot0:UpdateContent(slot1)
end

slot0_0.RegisterBtn = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot1_1.onYes then
			slot1_1.onYes()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.UpdateContent = function(slot0, slot1)
	slot2 = slot1.drop
	slot0.label1.text = i18n("skin_purchase_confirm", slot2:getName(), slot1.price, slot1.skinName)

	setActive(slot0.label1, false)
	setActive(slot0.label1, true)

	slot0.nameTxt.text = slot2:getName()
end

slot0_0.UpdateItem = function(slot0, slot1)
	updateDrop(slot0.leftItemTr, slot1.drop)
end

slot0_0.Hide = function(slot0)
	slot0.settings = nil

	slot0_0.super.Hide(slot0)
	slot0:Destroy()
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
