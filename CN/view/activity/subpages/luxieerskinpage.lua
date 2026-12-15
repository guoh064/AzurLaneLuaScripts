local slot0_0
slot0_0 = class("LuXieErSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, setColorStr(slot0.nday, "#ffffff") .. setColorStr("/" .. #slot0.taskGroup, "#ffffff"))
end

return slot0_0
