local slot0_0
slot0_0 = class("HuanMengMainPtHybridPage", import(".TemplatePage.PreviewPtHybridTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, setColorStr(slot1, "#bcbaec") .. "/" .. setColorStr(slot2, "#faf1f3"))
end

return slot0_0
