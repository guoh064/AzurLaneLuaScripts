local slot0_0
slot0_0 = class("SculptureTipPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SculptureTipUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.tip = slot0._tf:Find("tip")
end

slot0_0.OnInit = function(slot0)
end

slot0_0.Show = function(slot0_1)
	slot0_0.super.Show(slot0_1)
	setActive(slot0_1.tip, true)
	onDelayTick(function ()
		slot0_1:Hide()
	end, 2)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	setActive(slot0.tip, false)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
