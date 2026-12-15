local slot0_0
slot0_0 = class("IslandShipStatusBox", import(".IslandShipStatusPage"))

slot0_0.getUIName = function(slot0)
	return "IslandShipStatusBox"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.hideBtn = slot0._tf:Find("close")
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.hideBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0, ...)
	slot0_0.super.OnShow(slot0, ...)
	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 1
	})
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
end

return slot0_0
