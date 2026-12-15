local slot0_0
slot0_0 = class("AprilFoolDiscovery2026UI", import("view.activity.CorePage.Helena.HelenaCoreActivityUI"))

slot0_0.getUIName = function(slot0)
	return "AprilFoolDiscovery2026UI"
end

slot0_0.init = function(slot0, ...)
	slot0_0.super.init(slot0, ...)
	setText(slot0._tf:Find("adapt/TopPage/top/deco/Text"), i18n("SardiniaSPCoreActivityUI_title"))
end

return slot0_0
