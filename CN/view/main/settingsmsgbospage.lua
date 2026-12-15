local slot0_0
slot0_0 = class("SettingsMsgBosPage", import("..base.BaseSubView"))
slot0_0.ALIGN_CENTER = 0
slot0_0.ALIGN_LEFT = 1

slot0_0.getUIName = function(slot0)
	return "SetttingMsgbox"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.textTr = slot0._tf:Find("window/view/content/Text")
	slot0.text = slot0.textTr:GetComponent(typeof(Text))
	slot0.scrollrect = slot0._tf:Find("window/view/content")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)

	slot0.text.text = slot1

	slot0:UpdateLayout(slot2 or slot0_0.ALIGN_CENTER)

	slot0.scrollrect:GetComponent(typeof(ScrollRect)).verticalNormalizedPosition = 1

	slot0._tf:SetAsLastSibling()
end

slot0_0.UpdateLayout = function(slot0, slot1)
	local slot2, slot3
	slot2 = Vector2(0.5, 0.5)
	slot3 = TextAnchor.MiddleCenter

	if slot1 == slot0_0.ALIGN_LEFT then
		slot2 = Vector2(0, 1)
		slot3 = TextAnchor.UpperLeft
	end

	slot0.textTr.pivot = slot2
	slot0.text.alignment = slot3

	setAnchoredPosition(slot0.textTr, {
		x = slot0.textTr:GetComponent(typeof(LayoutElement)).preferredWidth * (slot2.x - 0.5)
	})
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)

	slot0.text.text = ""
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
