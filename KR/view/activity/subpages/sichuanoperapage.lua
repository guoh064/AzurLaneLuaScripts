local slot0_0
slot0_0 = class("SiChuanOperaPage", import(".TemplatePage.LoginTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.dayText = slot0._tf:Find("AD/DayText")
	slot0.url = slot0._tf:Find("AD/url")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.url, function ()
		Application.OpenURL(slot0_1.activity:getConfig("config_client"))
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayText, string.format("%02d", slot0.nday))
end

return slot0_0
