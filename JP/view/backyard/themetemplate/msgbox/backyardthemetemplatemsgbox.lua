local slot0_0
slot0_0 = class("BackYardThemeTemplateMsgBox", import("....base.BaseSubView"))
slot0_0.TYPE_TEXT = 1
slot0_0.TYPE_IMAGE = 2

slot0_0.getUIName = function(slot0)
	return "BackYardThemeTemplateMsgBox"
end

slot0_0.OnLoaded = function(slot0)
	slot0.frame = slot0._tf:Find("window1")
	slot0.content = slot0._tf:Find("window1/content"):GetComponent(typeof(Text))
	slot0.frame1 = slot0._tf:Find("window2")
	slot0.content1 = slot0._tf:Find("window2/content"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("window2/mask/Icon"):GetComponent(typeof(RawImage))
	slot0.cancelBtn = slot0._tf:Find("btns/cancel")
	slot0.cancelBtnTxt = slot0._tf:Find("btns/cancel/Text"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("btns/confirm")
	slot0.confirmBtnTxt = slot0._tf:Find("btns/confirm/Text"):GetComponent(typeof(Text))
	slot0._parentTF = slot0._tf.parent

	setText(slot0._tf:Find("title"), i18n("words_information"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()

		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()

		if slot0_1.onYes then
			slot0_1.onYes()
		end
	end, SFX_PANEL)
end

slot0_0.SetUp = function(slot0_1, slot1)
	local slot2
	slot0_1.onYes = slot1.onYes
	slot0_1.onCancel = slot1.onCancel
	slot0_1.cancelBtnTxt.text = slot1.cancelTxt or i18n("word_cancel")
	slot0_1.confirmBtnTxt.text = slot1.confirmTxt or i18n("word_ok")
	slot2 = slot1.type
	slot2 = slot2 or slot0_0.TYPE_TEXT

	if slot2 == slot0_0.TYPE_TEXT then
		slot0_1.content.text = slot1.content
	elseif slot2 == slot0_0.TYPE_IMAGE then
		slot0_1.content1.text = slot1.content

		BackYardThemeTempalteUtil.GetNonCacheTexture(slot1.srpiteName, slot1.md5, function (slot0)
			if not IsNil(slot0_1.icon) and slot0 then
				slot0_1.icon.texture = slot0
			end
		end)
	end

	setActive(slot0_1.frame, slot2 == slot0_0.TYPE_TEXT)
	setActive(slot0_1.frame1, slot2 == slot0_0.TYPE_IMAGE)
	setActive(slot0_1.cancelBtn, not slot1.hideNo)
	slot0_1:Show()
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	SetParent(slot0._tf, pg.UIMgr.GetInstance().OverlayMain)
end

slot0_0.Hide = function(slot0)
	if not IsNil(slot0.icon.texture) then
		Object.Destroy(slot0.icon.texture)

		slot0.icon.texture = nil
	end

	slot0_0.super.Hide(slot0)
	SetParent(slot0._tf, slot0._parentTF)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
