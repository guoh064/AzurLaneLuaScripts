local slot0_0
slot0_0 = class("SettingsAccountCHTPanle", import(".SettingsAccountCHPanle"))

slot0_0.GetTitle = function(slot0)
	return "注銷"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setText(findTF(slot0._tf, "delete/Text"), "注銷")
end

return slot0_0
