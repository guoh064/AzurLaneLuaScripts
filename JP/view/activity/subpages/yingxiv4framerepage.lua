local slot0_0
slot0_0 = class("YingxiV4FrameRePage", import(".TemplatePage.NewFrameTemplatePage"))

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	setActive(slot0.switchBtn, false)
end

return slot0_0
