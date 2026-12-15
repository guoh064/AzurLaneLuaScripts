local slot0_0
slot0_0 = class("ChaoZhiPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, setColorStr(slot1, "#ffeab7") .. setColorStr("/" .. slot2, "#ffda7e"))
end

return slot0_0
