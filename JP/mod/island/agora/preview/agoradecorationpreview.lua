local slot0_0
slot0_0 = class("AgoraDecorationPreview", import("Mod.Island.Core.View.IslandASynLoadSubView"))

slot0_0.GetUIName = function(slot0)
	return "IslandAgoraPreviewDecorationUI"
end

slot0_0.OnInit = function(slot0_1, slot1)
	slot0_1.backBtn = slot0_1._tf:Find("top/back")

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Op("GoBackLastExitPoint")
	end, SFX_CANCEL)
	setText(slot0_1._tf:Find("top/title/Text"), i18n("island_agora_furniure_preview"))
end

slot0_0.Execute = function(slot0, slot1, ...)
	if not slot0[slot1] then
		return
	end

	slot0_0.super.Execute(slot0, slot1, ...)
end

return slot0_0
