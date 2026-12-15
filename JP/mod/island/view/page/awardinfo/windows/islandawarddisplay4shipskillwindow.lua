local slot0_0
slot0_0 = class("IslandAwardDisplay4ShipSkillWindow", import(".IslandAwardDisplayWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandAwardDisplayForShipSkillUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.nameTxt = slot0._tf:Find("frame/bg/item/name"):GetComponent(typeof(Text))
	slot0.levelTxt = slot0._tf:Find("frame/bg/item/level"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("frame/bg/item/desc"):GetComponent(typeof(Text))
	slot0.iconTr = slot0._tf:Find("frame/bg/item/icon")
	slot0.uiNewStart = UIItemList.New(slot0._tf:Find("frame/bg/starts"), slot0._tf:Find("frame/bg/starts/tpl"))
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot1.awards = {}

	slot0_0.super.Show(slot0, slot1)

	slot0.title.text = i18n("island_unlock_skill")
	slot2 = slot1.skill
	slot0.nameTxt.text = slot2:GetName()
	slot0.levelTxt.text = "[Lv." .. slot2:GetLevel() .. "]"
	slot0.descTxt.text = slot2:GetEffectDesc()

	GetImageSpriteFromAtlasAsync("island/IslandSkillIcon/" .. slot2:GetIcon(), "", slot0.iconTr)
	slot0:UpdateBreakLevel(slot1.ship)
end

slot0_0.UpdateBreakLevel = function(slot0, slot1_1)
	local slot2
	slot2 = slot1_1:GetBreakMaxLevel()

	slot0.uiNewStart:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("Image"), slot1 < slot1_1:GetBreakLevel())
		end
	end)
	slot0.uiNewStart:align(slot2)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
