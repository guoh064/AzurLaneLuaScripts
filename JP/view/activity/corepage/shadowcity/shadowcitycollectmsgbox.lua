local slot0_0
slot0_0 = class("ShadowCityCollectMsgBox", import("view.activity.CorePage.DOA.DOACoreActivityMsgBox"))

slot0_0.getUIName = function(slot0)
	return "ShadowCityCollectMsgBox"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setText(slot0.window:Find("top/title"), i18n("island_get_way"))
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0, slot1)
	slot0:setWindowSize(#slot1.skipable_list - 1)
end

slot0_0.setWindowSize = function(slot0, slot1)
	setSizeDelta(slot0.window:Find("bg"), Vector2(769, 440 + 50 * slot1))
end

return slot0_0
