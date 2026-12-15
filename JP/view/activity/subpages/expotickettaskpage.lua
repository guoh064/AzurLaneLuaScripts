local slot0_0
slot0_0 = class("ExpoTicketTaskPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, setColorStr(slot0.nday, "#70FFEC") .. "/" .. #slot0.taskGroup)
end

slot0_0.GetProgressColor = function(slot0)
	return "#70FFFD", "#E1FFFF"
end

return slot0_0
