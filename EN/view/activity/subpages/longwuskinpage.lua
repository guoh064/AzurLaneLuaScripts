local slot0_0
slot0_0 = class("LongwuSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, setColorStr(slot0.nday, "#fcfbeb"))
end

slot0_0.GetProgressColor = function(slot0)
	return "#1d5073", "#1d5073"
end

return slot0_0
