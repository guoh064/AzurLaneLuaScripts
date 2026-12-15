local slot0_0
slot0_0 = class("KelifulanSkinRePage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, setColorStr(slot0.nday, "#f56544") .. "/" .. #slot0.taskGroup)
end

slot0_0.GetProgressColor = function(slot0)
	return "#f56544", "#efdf1e6"
end

return slot0_0
