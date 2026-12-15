local slot0_0
slot0_0 = class("GongHaiPtRePage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	setText(slot0.bg:Find("title"), i18n("pt_count_tip"))
end

return slot0_0
