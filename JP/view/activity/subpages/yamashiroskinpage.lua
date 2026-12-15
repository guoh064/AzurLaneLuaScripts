local slot0_0
slot0_0 = class("YamashiroSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, slot0.nday .. setColorStr("/" .. #slot0.taskGroup, COLOR_WHITE))
end

return slot0_0
