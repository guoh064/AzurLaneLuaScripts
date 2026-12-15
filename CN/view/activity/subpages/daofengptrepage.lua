local slot0_0
slot0_0 = class("DaofengPTRePage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, setColorStr(slot1, "#915167") .. "/" .. slot2)
	LoadImageSpriteAsync(slot0.ptData:GetRes():getIcon(), "", slot0._tf:Find("AD/icon"), false)
end

return slot0_0
