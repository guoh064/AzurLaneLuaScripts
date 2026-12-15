local slot0_0
slot0_0 = class("JapanV2framePage", import(".TemplatePage.FrameTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setActive(slot0.gotBtn, false)
end

return slot0_0
