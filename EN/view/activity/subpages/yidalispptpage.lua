local slot0_0
slot0_0 = class("YidaliSPPTPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, (slot3 >= 1 and setColorStr(slot1, COLOR_GREEN) or setColorStr(slot1, COLOR_WHITE)) .. "/" .. slot2)
end

return slot0_0
