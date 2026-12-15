local slot0_0
slot0_0 = class("NewYearShrineBuffView", import(".ShrineBuffView"))

slot0_0.getUIName = function(slot0)
	return "NewYearShrineBuff"
end

slot0_0.initUI = function(slot0_1)
	local slot1
	slot0_0.super.initUI(slot0_1)

	slot0_1.dft = GetComponent(slot0_1._tf, "DftAniEvent")
	slot1 = slot0_1.dft

	slot1:SetStartEvent(function ()
		setButtonEnabled(slot0_1.backBtn, false)
	end)

	slot1 = slot0_1.dft

	slot1:SetEndEvent(function ()
		setButtonEnabled(slot0_1.backBtn, true)
	end)
end

return slot0_0
