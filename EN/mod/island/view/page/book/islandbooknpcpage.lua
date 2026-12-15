local slot0_0
slot0_0 = class("IslandBookNpcPage", import(".IslandBookItemPage"))

slot0_0.getUIName = function(slot0)
	return "IslandBookNpcUI"
end

slot0_0.GetIllustrationType = function(slot0)
	return IslandIllustration.TYPES.NPC
end

slot0_0.GetHelpTip = function(slot0)
	return i18n("island_guide_help_npc")
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.postNameTF = slot0.rightTF:Find("post/Text")
end

slot0_0.FlushRightPanel = function(slot0)
	slot0_0.super.FlushRightPanel(slot0)

	if not slot0.showIllustration then
		return
	end

	setText(slot0.postNameTF, pg.island_npc_hud[slot0.showIllustration:getLinkConfig("group")].title)
end

return slot0_0
