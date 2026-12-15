local slot0_0
slot0_0 = class("CravenCheeringSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.step_txt = slot0.bg:Find("step_text")
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.step_txt, setColorStr(slot0.nday, "#89FF59FF") .. "/" .. #slot0.taskGroup)
end

return slot0_0
