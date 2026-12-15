local slot0_0
slot0_0 = class("IslandBookCharPage", import(".IslandBookItemPage"))

slot0_0.getUIName = function(slot0)
	return "IslandBookCharUI"
end

slot0_0.GetIllustrationType = function(slot0)
	return IslandIllustration.TYPES.CHAR
end

slot0_0.GetHelpTip = function(slot0)
	return i18n("island_guide_help")
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.starList = UIItemList.New(slot0.rightTF:Find("stars"), slot0.rightTF:Find("stars/tpl"))
end

slot0_0.FlushRightPanel = function(slot0)
	local slot2, slot3, slot4_1
	slot0_0.super.FlushRightPanel(slot0)

	if not slot0.showIllustration then
		return
	end

	slot2 = slot0.showIllustration:GetLinkConfigID()
	slot3 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot2)

	setText(slot0.rightTF:Find("level"), slot0.showIllustration:GetStatus() == IslandIllustration.STATUS.UNLOCK and "Lv." .. slot3:GetLevel() or "")
	setScrollTextWithSize(slot0.rightNameTF, slot0.rightTF:Find("scroll_name/Text"), slot0.showIllustration:GetName(), 11)

	slot4_1 = slot3 and slot3:GetBreakLevel() or 0

	slot0.starList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("Image"), slot1 + 1 <= slot4_1)
		end
	end)
	slot0.starList:align(slot0:GetShipBreakMaxLevel(slot2))
end

slot0_0.GetShipBreakMaxLevel = function(slot0, slot1)
	return pg.island_chara_template[slot1].upgrade_level[2] + 1
end

return slot0_0
