local slot0_0
slot0_0 = class("SelectSkinMsgbox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SelectSkinMsgboxUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.cancelBtn = slot0._tf:Find("window/button_container/cancel")
	slot0.confirmBtn = slot0._tf:Find("window/button_container/confirm")
	slot0.contentTxt = slot0._tf:Find("window/frame/content"):GetComponent(typeof(Text))
	slot0.leftItemTr = slot0._tf:Find("window/frame/left")
	slot0.rightItemTr = slot0._tf:Find("window/frame/right")
	slot0.leftNameTxt = slot0.leftItemTr:Find("name_bg/Text"):GetComponent(typeof(Text))
	slot0.rightNameTxt = slot0.rightItemTr:Find("name_bg/Text"):GetComponent(typeof(Text))

	setText(slot0.cancelBtn:Find("pic"), i18n("msgbox_text_cancel"))
	setText(slot0.confirmBtn:Find("pic"), i18n("msgbox_text_confirm"))
	setText(slot0._tf:Find("window/top/bg/infomation/title"), i18n("title_info"))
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

slot0_0.Show = function(slot0_1, slot1_1)
	local slot2, slot3
	slot0_0.super.Show(slot0_1)

	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0_1._tf)

	slot0_1.contentTxt.text = slot1_1.content

	updateDrop(slot0_1.leftItemTr, slot1_1.leftDrop)
	updateDrop(slot0_1.rightItemTr, slot1_1.rightDrop)

	slot3 = slot1_1.leftDrop
	slot0_1.leftNameTxt.text = slot3:getConfig("name")
	slot3 = slot1_1.rightDrop
	slot0_1.rightNameTxt.text = slot3:getConfig("name")

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()

		if slot1_1.onYes then
			slot1_1.onYes()
		end
	end, SFX_PANEL)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
