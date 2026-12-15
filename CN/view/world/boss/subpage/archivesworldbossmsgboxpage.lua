local slot0_0
slot0_0 = class("ArchivesWorldBossMsgboxPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ArchivesWorldBossMsgboxUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.yesBtn = slot0._tf:Find("Box/ConfirmBtn")
	slot0.cancelBtn = slot0._tf:Find("Box/CancelBtn")
	slot0.contentTxt = slot0._tf:Find("Box/Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.yesBtn, function ()
		if slot0_1.onYes then
			slot0_1.onYes()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.contentTxt.text = slot1.content
	slot0.onYes = slot1.onYes
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.onYes then
		slot0.onYes = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
