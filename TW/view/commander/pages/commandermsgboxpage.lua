local slot0_0
slot0_0 = class("CommanderMsgBoxPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderMsgBoxUI"
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.cancelBtn = slot1:Find("frame/cancel_btn")
	slot1 = slot0_1._tf
	slot0_1.text = slot1:Find("frame/bg/content/Text")
	slot1 = slot0_1._tf
	slot0_1.text1 = slot1:Find("frame/bg/content/Text1")
	slot1 = slot0_1._tf
	slot0_1.text2 = slot1:Find("frame/bg/content/Text2")
	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("frame/confirm_btn")
	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("frame/close_btn")

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1_1)
	slot0_0.super.Show(slot0_1)

	if slot1_1.content1 then
		setText(slot0_1.text1, slot1_1.content)
		setText(slot0_1.text2, slot1_1.content1)
	elseif slot1_1.content then
		setText(slot0_1.text, setColorStr(slot1_1.content, "#847D7B"))
	end

	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()

		if slot1_1.onNo then
			slot1_1.onNo()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()

		if slot1_1.onYes then
			slot1_1.onYes()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()

		if slot1_1.onClose then
			slot1_1.onClose()
		end
	end, SFX_PANEL)

	if slot1_1.onShow then
		slot1_1.onShow()
	end

	slot0_1._tf:SetAsLastSibling()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	setText(slot0.text, "")
	setText(slot0.text1, "")
	setText(slot0.text2, "")
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
