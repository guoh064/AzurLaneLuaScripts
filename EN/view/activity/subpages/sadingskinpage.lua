local slot0_0
slot0_0 = class("SaDingSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, setColorStr(slot0.nday, "#ABA9FF") .. "/" .. #slot0.taskGroup)
end

slot0_0.GetProgressColor = function(slot0)
	return "#ABA9FF", "#EBEAF7"
end

return slot0_0
