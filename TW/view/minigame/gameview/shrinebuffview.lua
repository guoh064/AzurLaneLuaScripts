slot0 = class("ShrineBuffView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "ShrineBuff"
end

slot0.OnInit = function(slot0)
	slot0:Show()
	slot0:initData()
	slot0:initUI()
	slot0:updateView()
end

slot0.OnDestroy = function(slot0)
	slot0.contextData.onClose()

	slot0.lockBackPress = false
end

slot0.initData = function(slot0)
	slot0.lockBackPress = true
end

slot0.initUI = function(slot0_1)
	local slot5
	slot0_1.bg = slot0_1._tf:Find("BG")
	slot0_1.backBtn = slot0_1._tf:Find("BackBtn")
	slot0_1.buffListTF = slot0_1._tf:Find("Main/BuffList")

	for slot4_1 = 1, 3 do
		slot5 = slot0_1.buffListTF

		onButton(slot0_1, slot5:GetChild(slot4_1 - 1), function ()
			slot0_1.contextData.onSelect(slot4_1)
			slot0_1:Destroy()
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Destroy()
	end, SFX_CANCEL)
end

slot0.updateView = function(slot0)
end

return slot0
