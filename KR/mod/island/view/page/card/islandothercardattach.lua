local slot0_0
slot0_0 = class("IslandOtherCardAttach", import(".external.IslandOtherCardLayer"))

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)
	onNextTick(function ()
		slot0_1:ExtraHandle()
	end)
end

slot0_0.ExtraHandle = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.closeView = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.contextData.container)
	slot0.contextData.onClose()
end

return slot0_0
