local slot0_0
slot0_0 = class("NeihuadaSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, setColorStr(slot0.nday, "#edb46b") .. "/" .. #slot0.taskGroup)
end

slot0_0.GetProgressColor = function(slot0)
	return "#edb46b"
end

return slot0_0
