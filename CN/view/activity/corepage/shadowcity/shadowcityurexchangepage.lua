local slot0_0
slot0_0 = class("ShadowCityURExchangePage", import("view.activity.CorePage.GeZiUR.GeZiURExchangePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setText(slot0._msgBoxLabel, i18n("title_info"))
end

return slot0_0
