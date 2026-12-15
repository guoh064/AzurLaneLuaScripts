local slot0_0
slot0_0 = class("LycorisActivationPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	slot0:PlayStory()
	setText(slot0.dayTF, tostring(slot0.nday) .. "/7")
end

return slot0_0
