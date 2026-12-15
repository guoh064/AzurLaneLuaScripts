local slot0_0
slot0_0 = class("CmdLevelFormationPanel", import("..base.BasePanel"))

slot0_0.init = function(slot0)
	slot0.descPanel = slot0._tf:Find("desc")
	slot0.descFrameTF = slot0._tf:Find("desc/frame")
	slot0.descPos1 = slot0.descFrameTF:Find("commander1/frame/info")
	slot0.descPos2 = slot0.descFrameTF:Find("commander2/frame/info")
	slot0.skillTFPos1 = slot0.descFrameTF:Find("commander1/skill_info")
	slot0.skillTFPos2 = slot0.descFrameTF:Find("commander2/skill_info")
	slot0.abilitysTF = UIItemList.New(slot0.descFrameTF:Find("atttr_panel/abilitys/mask/content"), slot0.descFrameTF:Find("atttr_panel/abilitys/mask/content/attr"))
	slot0.talentsTF = UIItemList.New(slot0.descFrameTF:Find("atttr_panel/talents/mask/content"), slot0.descFrameTF:Find("atttr_panel/talents/mask/content/attr"))
	slot0.abilityArr = slot0._tf:Find("desc/frame/atttr_panel/abilitys/arr")
	slot0.talentsArr = slot0._tf:Find("desc/frame/atttr_panel/talents/arr")
	slot0.animtion = slot0.descPanel:GetComponent("Animation")
	slot0.animtionEvent = slot0._tf:Find("desc"):GetComponent(typeof(DftAniEvent))
end

slot0_0.update = function(slot0, slot1, slot2)
	slot0.callback = slot2

	assert(slot1)

	slot0.fleet = slot1

	slot0:updateDesc()
end

slot0_0.attach = function(slot0_1, slot1)
	slot0_0.super.attach(slot0_1, slot1)
	setActive(slot0_1._go, false)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:close()
	end, SFX_PANEL)
end

slot0_0.playAnim = function(slot0, slot1)
	slot0.animtion:Play(slot1)
end

slot0_0.open = function(slot0)
	slot0:playAnim("cmdopen")
	setActive(slot0._go, true)
	setParent(slot0._go, pg.UIMgr.GetInstance().OverlayMain)
	slot0._tf:SetAsLastSibling()
end

slot0_0.close = function(slot0)
	slot0:playAnim("cmdclose")
	setActive(slot0._go, false)
end

slot0_0.updateDesc = function(slot0)
	slot1 = slot0.fleet:getCommanders()

	for slot5 = 1, CommanderConst.MAX_FORMATION_POS do
		slot6 = slot1[slot5]

		slot0:updateCommander(slot0["descPos" .. slot5], slot5, slot6)
		slot0:updateSkillTF(slot6, slot0["skillTFPos" .. slot5])
	end

	slot0:updateAdditions()
end

slot0_0.updateAdditions = function(slot0)
	local slot1, slot4, slot2_1, slot3_1
	slot1 = slot0.fleet
	slot2_1 = _.values(slot1:getCommandersTalentDesc())
	slot3_1, slot4 = slot1:getCommandersAddition()

	slot0.abilitysTF:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			setText(slot2:Find("name"), AttributeType.Type2Name(slot3.attrName))
			setText(slot2:Find("Text"), string.format("%0.3f", slot3.value) .. "%")
			GetImageSpriteFromAtlasAsync("attricon", slot3.attrName, slot2:Find("icon"), false)
			setActive(slot2:Find("bg"), slot1 % 2 ~= 0)
		end
	end)
	slot0.abilitysTF:align(#slot3_1)
	setActive(slot0.abilityArr, #slot3_1 > 4)
	slot0.talentsTF:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			setScrollText(findTF(slot2, "name_mask/name"), slot3.name)
			setText(slot2:Find("Text"), slot3.value .. (slot3.type == CommanderConst.TALENT_ADDITION_RATIO and "%" or ""))
			setActive(slot2:Find("bg"), slot1 % 2 ~= 0)
		end
	end)
	slot0.talentsTF:align(#slot2_1)
	setActive(slot0.talentsArr, #slot2_1 > 4)
end

slot0_0.updateSkillTF = function(slot0, slot1, slot2)
	setActive(slot2, slot1)

	if slot1 then
		slot3 = slot1:getSkills()[1]

		GetImageSpriteFromAtlasAsync("CommanderSkillIcon/" .. slot3:getConfig("icon"), "", slot2:Find("icon"))
		setText(slot2:Find("level"), "Lv." .. slot3:getLevel())
	end
end

slot0_0.updateCommander = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot7, slot8
	slot4 = slot1:Find("add")
	slot5 = slot1:Find("info")

	if slot3 then
		slot7 = slot1:Find("info/frame")

		GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot3:getPainting(), "", slot1:Find("info/mask/icon"))

		slot8 = slot1:Find("info/name")

		if slot8 then
			setText(slot8, slot3:getName())
		end

		setImageSprite(slot7, GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot3:getRarity())))
	end

	onButton(slot0_1, slot5, function ()
		if slot0_1.callback then
			slot0_1.callback(slot2_1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot4, function ()
		if slot0_1.callback then
			slot0_1.callback(slot2_1)
		end
	end, SFX_PANEL)
	setActive(slot4, not slot3)
	setActive(slot5, slot3)
end

slot0_0.enable = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

slot0_0.clear = function(slot0)
	setActive(slot0._go, false)
	setParent(slot0._go, slot0.parent.topPanel)
end

return slot0_0
