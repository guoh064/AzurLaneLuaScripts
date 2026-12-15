slot0 = class("WorldCommanderFormationPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldCommanderFormationUI"
end

slot0.OnInit = function(slot0_1)
	slot0_1.samllTF = slot0_1.rtAdapt:Find("small")

	setActive(slot0_1.samllTF, true)

	slot0_1.pos1 = slot0_1.samllTF:Find("commander1")
	slot0_1.pos2 = slot0_1.samllTF:Find("commander2")
	slot0_1.smallSalvageMask = slot0_1.samllTF:Find("salvage_mask")

	setText(slot0_1.smallSalvageMask:Find("text_bg/Text"), i18n("world_catsearch_help_4"))

	slot0_1.descPanel = slot0_1.rtAdapt:Find("desc")

	setActive(slot0_1.descPanel, false)

	slot0_1.descFrameTF = slot0_1.rtAdapt:Find("desc/frame")
	slot0_1.descSalvageMask = slot0_1.descFrameTF:Find("salvage_mask")

	setText(slot0_1.descSalvageMask:Find("text_bg/Text"), i18n("world_catsearch_help_5"))

	slot0_1.descPos1 = slot0_1.descFrameTF:Find("commander1/frame/info")
	slot0_1.descPos2 = slot0_1.descFrameTF:Find("commander2/frame/info")
	slot0_1.skillTFPos1 = slot0_1.descFrameTF:Find("commander1/skill_info")
	slot0_1.skillTFPos2 = slot0_1.descFrameTF:Find("commander2/skill_info")
	slot0_1.abilitysTF = UIItemList.New(slot0_1.descFrameTF:Find("atttr_panel/abilitys/mask/content"), slot0_1.descFrameTF:Find("atttr_panel/abilitys/mask/content/attr"))
	slot0_1.talentsTF = UIItemList.New(slot0_1.descFrameTF:Find("atttr_panel/talents/mask/content"), slot0_1.descFrameTF:Find("atttr_panel/talents/mask/content/attr"))
	slot0_1.abilityArr = slot0_1.rtAdapt:Find("desc/frame/atttr_panel/abilitys/arr")
	slot0_1.talentsArr = slot0_1.rtAdapt:Find("desc/frame/atttr_panel/talents/arr")
	slot0_1.restAllBtn = slot0_1.descFrameTF:Find("rest_all")

	setActive(slot0_1.restAllBtn, false)

	slot0_1.quickBtn = slot0_1.descFrameTF:Find("quick_btn")

	setActive(slot0_1.quickBtn, false)
	onButton(slot0_1, slot0_1.samllTF, function ()
		slot0_1:openDescPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.descPanel, function ()
		slot0_1:closeDescPanel()
	end, SFX_PANEL)
	setText(slot0_1.rtAdapt:Find("desc/frame/atttr_panel/abilitys/title/Text"), i18n("commander_subtile_ablity"))
	setText(slot0_1.rtAdapt:Find("desc/frame/atttr_panel/talents/title/Text"), i18n("commander_subtile_talent"))
end

slot0.Update = function(slot0, slot1)
	slot0.fleet = slot1
	slot2 = slot0.fleet:getCommanders()

	for slot6 = 1, CommanderConst.MAX_FORMATION_POS do
		assert(slot0["pos" .. slot6], "pos tf can not nil")
		slot0:updateCommander(slot0["pos" .. slot6], slot6, slot2[slot6])
	end

	slot0:updateDesc()
	setActive(slot0.smallSalvageMask, slot0.fleet:IsCatSalvage())
	setActive(slot0.descSalvageMask, slot0.fleet:IsCatSalvage())
end

slot0.openDescPanel = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1 or 0.2

	if LeanTween.isTweening(go(slot0_1.samllTF)) or LeanTween.isTweening(go(slot0_1.descFrameTF)) then
		return
	end

	setAnchoredPosition(slot0_1.samllTF, {
		x = 0
	})
	LeanTween.moveX(slot0_1.samllTF, 800, slot2_1):setOnComplete(System.Action(function ()
		setActive(slot0_1.descPanel, true)
		pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
		setAnchoredPosition(slot0_1.descFrameTF, {
			x = 800
		})
		LeanTween.moveX(slot0_1.descFrameTF, 0, slot2_1)
	end))

	slot0_1.contextData.inDescPage = true

	slot0_1._tf:SetAsLastSibling()
end

slot0.closeDescPanel = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1 or 0.2

	if LeanTween.isTweening(go(slot0_1.samllTF)) or LeanTween.isTweening(go(slot0_1.descFrameTF)) then
		return
	end

	setAnchoredPosition(slot0_1.descFrameTF, {
		x = 0
	})

	slot3 = LeanTween.moveX(slot0_1.descFrameTF, 800, slot2_1)

	slot3:setOnComplete(System.Action(function ()
		setActive(slot0_1.descPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)
		setAnchoredPosition(slot0_1.samllTF, {
			x = 800
		})
		LeanTween.moveX(slot0_1.samllTF, 0, slot2_1)
	end))

	slot0_1.contextData.inDescPage = false
end

slot0.updateDesc = function(slot0)
	slot1 = slot0.fleet:getCommanders()

	for slot5 = 1, CommanderConst.MAX_FORMATION_POS do
		slot6 = slot1[slot5]

		assert(slot0["pos" .. slot5], "pos tf can not nil")
		slot0:updateCommander(slot0["descPos" .. slot5], slot5, slot6, true)
		slot0:updateSkillTF(slot6, slot0["skillTFPos" .. slot5])
	end

	slot0:updateAdditions()
end

slot0.updateAdditions = function(slot0)
	local slot1, slot4, slot2_1, slot3_1
	slot1 = slot0.fleet
	slot2_1 = _.values(slot1:getCommandersTalentDesc())
	slot3_1, slot4 = slot1:getCommandersAddition()

	slot0.abilitysTF:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			setText(slot2:Find("name"), AttributeType.Type2Name(slot3.attrName))
			setText(slot2:Find("Text"), "+" .. math.floor(slot3.value * 1000) / 1000 .. "%")
			GetImageSpriteFromAtlasAsync("attricon", slot3.attrName, slot2:Find("icon"), false)
			setImageAlpha(slot2:Find("bg"), slot1 % 2)
		end
	end)
	slot0.abilitysTF:align(#slot3_1)
	setActive(slot0.abilityArr, #slot3_1 > 4)
	slot0.talentsTF:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			setScrollText(findTF(slot2, "name_mask/name"), slot3.name)
			setText(slot2:Find("Text"), (slot3.value > 0 and "+" or "") .. slot3.value .. (slot3.type == CommanderConst.TALENT_ADDITION_RATIO and "%" or ""))
			setImageAlpha(slot2:Find("bg"), slot1 % 2)
		end
	end)
	slot0.talentsTF:align(#slot2_1)
	setActive(slot0.talentsArr, #slot2_1 > 4)
end

slot0.updateSkillTF = function(slot0_1, slot1, slot2)
	setActive(slot2, slot1)

	if slot1 then
		local slot3_1
		slot3_1 = slot1:getSkills()[1]

		GetImageSpriteFromAtlasAsync("CommanderSkillIcon/" .. slot3_1:getConfig("icon"), "", slot2:Find("icon"))
		setText(slot2:Find("level"), "Lv." .. slot3_1:getLevel())
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(WorldDetailMediator.OnCmdSkill, slot3_1)
		end, SFX_PANEL)

		return
	end

	removeOnButton(slot2)
end

slot0.updateCommander = function(slot0, slot1, slot2, slot3, slot4)
	local slot9
	slot5 = slot1:Find("add")
	slot6 = slot1:Find("info")

	if slot3 then
		slot8 = slot1:Find("info/frame")

		GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot3:getPainting(), "", slot1:Find("info/mask/icon"))

		slot9 = slot1:Find("info/name")

		if slot9 then
			setText(slot9, slot3:getName())
		end

		setImageSprite(slot8, GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot3:getRarity())))
	end

	setActive(slot5, not slot3)
	setActive(slot6, slot3)
end

slot0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		LeanTween.cancel(go(slot0.samllTF))
		LeanTween.cancel(go(slot0.descFrameTF))

		if isActive(slot0.descPanel) then
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
		end
	end
end

return slot0
