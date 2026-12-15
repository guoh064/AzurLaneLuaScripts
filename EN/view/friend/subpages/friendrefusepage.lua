slot0 = class("FriendRefusePage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "FriendRefuseUI"
end

slot0.OnLoaded = function(slot0)
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot1 = slot1:Find("window/frame/Text")
	slot0_1.context = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.remind = slot1:Find("window/remind")
	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("window/confirm_btn")
	slot1 = slot0_1._tf
	slot0_1.cancelBtn = slot1:Find("window/cancel_btn")
	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("window/top/btnBack")
	slot1 = slot0_1.remind
	slot1 = slot1:Find("Text")
	slot0_1.checkLabel = slot1:GetComponent(typeof(Text))

	onButton(nil, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(nil, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(nil, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.isOn = false

	onToggle(nil, slot0_1.remind, function (slot0)
		slot0_1.isOn = slot0
	end, SFX_PANEL)
	onButton(nil, slot0_1.confirmBtn, function ()
		if slot0_1.func then
			slot0_1.func(slot0_1.isOn)
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0.Show = function(slot0, slot1, slot2, slot3)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.func = slot3
	slot0.context.text = slot1

	triggerToggle(slot0.remind, false)
	setActive(slot0._tf, true)

	slot0.checkLabel.text = slot2

	slot0._tf:SetAsLastSibling()
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)

	slot0.func = nil
	slot0.context.text = ""
	slot0.checkLabel.text = ""
end

slot0.OnDestroy = function(slot0)
	slot0:Hide()
	removeOnButton(slot0._tf)
	removeOnButton(slot0.cancelBtn)
end

return slot0
