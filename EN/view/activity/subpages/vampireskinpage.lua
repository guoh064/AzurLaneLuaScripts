local slot0_0
slot0_0 = class("VampireSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.bg:Find("total_day"), #slot0.taskGroup)
end

return slot0_0
