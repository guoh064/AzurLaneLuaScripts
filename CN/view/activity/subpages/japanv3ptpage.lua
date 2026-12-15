local slot0_0
slot0_0 = class("JapanV3PtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, setColorStr(slot1, "#1a97cb") .. "/" .. slot2)
end

return slot0_0
