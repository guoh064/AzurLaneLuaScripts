local slot0_0
slot0_0 = class("CommanderFormationPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderFormationUI"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"attricon",
		"weaponframes"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getCommanderResList = function(slot0, slot1, slot2)
	local slot3_1, slot4_1
	slot3_1 = {}

	slot4_1 = function(slot0)
		local slot2
		if slot0 then
			table.insert(slot3_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Commander.CommanderHrz, slot0:getPainting()))

			slot2 = slot0:getSkills()[1]

			if slot2 then
				table.insert(slot3_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Commander.CommanderSkillIcon, slot2:getConfig("icon")))
			end
		end
	end

	if slot1 then
		_.each(slot1:getCommanders(), function (slot0)
			slot4_1(slot0)
		end)
	end

	_.each(slot2 or {}, function (slot0)
		for slot4 = 1, CommanderConst.MAX_FORMATION_POS do
			slot4_1(slot0:getCommanderByPos(slot4))
		end
	end)

	return slot3_1
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	setActive(slot0_1.samllTF, true)

	slot0_1.pos1 = slot0_1.samllTF:Find("commander1")
	slot0_1.pos2 = slot0_1.samllTF:Find("commander2")

	setActive(slot0_1.descPanel, false)

	slot0_1.descFrameTF = slot0_1.descPanel:Find("frame")
	slot0_1.descPos1 = slot0_1.descFrameTF:Find("commander1/frame/info")
	slot0_1.descPos2 = slot0_1.descFrameTF:Find("commander2/frame/info")
	slot0_1.skillTFPos1 = slot0_1.descFrameTF:Find("commander1/skill_info")
	slot0_1.skillTFPos2 = slot0_1.descFrameTF:Find("commander2/skill_info")
	slot0_1.abilitysTF = UIItemList.New(slot0_1.descFrameTF:Find("atttr_panel/abilitys/mask/content"), slot0_1.descFrameTF:Find("atttr_panel/abilitys/mask/content/attr"))
	slot0_1.talentsTF = UIItemList.New(slot0_1.descFrameTF:Find("atttr_panel/talents/mask/content"), slot0_1.descFrameTF:Find("atttr_panel/talents/mask/content/attr"))
	slot0_1.abilityArr = slot0_1.descPanel:Find("frame/atttr_panel/abilitys/arr")
	slot0_1.talentsArr = slot0_1.descPanel:Find("frame/atttr_panel/talents/arr")
	slot0_1.restAllBtn = slot0_1.descFrameTF:Find("rest_all")
	slot1 = slot0_1.descFrameTF
	slot0_1.quickBtn = slot1:Find("quick_btn")
	slot0_1.recordCommanders = {
		slot0_1.recordPanel:Find("current/commanders/commander1/frame/info"),
		slot0_1.recordPanel:Find("current/commanders/commander2/frame/info")
	}
	slot0_1.reocrdSkills = {
		slot0_1.recordPanel:Find("current/commanders/commander1/skill_info"),
		slot0_1.recordPanel:Find("current/commanders/commander2/skill_info")
	}
	slot0_1.recordList = UIItemList.New(slot0_1.recordPanel:Find("record/content"), slot0_1.recordPanel:Find("record/content/commanders"))

	onButton(slot0_1, slot0_1.samllTF, function ()
		slot0_1:openDescPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.quickBtn, function ()
		slot0_1:OpenRecordPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		if isActive(slot0_1.recordPanel) then
			slot0_1:CloseRecordPanel()
		elseif isActive(slot0_1.descPanel) then
			slot0_1:closeDescPanel()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.restAllBtn, function ()
		slot0_1:emit(FormationMediator.COMMANDER_FORMATION_OP, {
			FleetType = LevelUIConst.FLEET_TYPE_SELECT,
			data = {
				type = LevelUIConst.COMMANDER_OP_REST_ALL
			},
			fleetId = slot0_1.fleet.id
		})
	end, SFX_PANEL)
	setText(slot0_1.descPanel:Find("frame/atttr_panel/abilitys/title/Text"), i18n("commander_subtile_ablity"))
	setText(slot0_1.descPanel:Find("frame/atttr_panel/talents/title/Text"), i18n("commander_subtile_talent"))
	setText(slot0_1.recordPanel:Find("current/title/Text"), i18n("commander_formation_prefab_fleet"))
end

slot0_0.Update = function(slot0_1, slot1, slot2)
	slot0_1.fleet = slot1
	slot0_1.prefabFleets = slot2

	SplitPackConst.DownloadByLuaArr(slot0_1:getCommanderResList(slot1, slot2), function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot0_1:updateAfterResDownload()
	end)
end

slot0_0.updateAfterResDownload = function(slot0)
	slot1 = slot0.fleet:getCommanders()

	for slot5 = 1, CommanderConst.MAX_FORMATION_POS do
		assert(slot0["pos" .. slot5], "pos tf can not nil")
		slot0:updateCommander(slot0["pos" .. slot5], slot5, slot1[slot5])
	end

	slot0:updateDesc()
	slot0:updateRecordPanel()
end

slot0_0.openDescPanel = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1 or 0.2

	if LeanTween.isTweening(go(slot0_1.samllTF)) or LeanTween.isTweening(go(slot0_1.descFrameTF)) then
		return
	end

	setAnchoredPosition(slot0_1.samllTF, {
		x = 0
	})

	slot3 = LeanTween.moveX(slot0_1.samllTF, 800, slot2_1)

	slot3:setOnComplete(System.Action(function ()
		setActive(slot0_1.descPanel, true)
		setActive(slot0_1.descBg, true)
		pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
		setAnchoredPosition(slot0_1.descFrameTF, {
			x = 800
		})
		LeanTween.moveX(slot0_1.descFrameTF, 0, slot2_1)
	end))

	slot0_1.contextData.inDescPage = true
end

slot0_0.closeDescPanel = function(slot0_1, slot1)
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
		setActive(slot0_1.descBg, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)
		setAnchoredPosition(slot0_1.samllTF, {
			x = 800
		})
		LeanTween.moveX(slot0_1.samllTF, 0, slot2_1)
	end))

	slot0_1.contextData.inDescPage = false
end

slot0_0.updateDesc = function(slot0)
	slot1 = slot0.fleet:getCommanders()

	for slot5 = 1, CommanderConst.MAX_FORMATION_POS do
		slot6 = slot1[slot5]

		assert(slot0["pos" .. slot5], "pos tf can not nil")
		slot0:updateCommander(slot0["descPos" .. slot5], slot5, slot6, true)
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
	Canvas.ForceUpdateCanvases()
end

slot0_0.updateSkillTF = function(slot0_1, slot1, slot2)
	setActive(slot2, slot1)

	if slot1 then
		local slot3_1
		slot3_1 = slot1:getSkills()[1]

		GetImageSpriteFromAtlasAsync("CommanderSkillIcon/" .. slot3_1:getConfig("icon"), "", slot2:Find("icon"))
		setText(slot2:Find("level"), "Lv." .. slot3_1:getLevel())
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(FormationMediator.ON_CMD_SKILL, slot3_1)
		end, SFX_PANEL)

		return
	end

	removeOnButton(slot2)
end

slot0_0.updateCommander = function(slot0_1, slot1, slot2_1, slot3, slot4)
	local slot5, slot6, slot8, slot9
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

	if slot4 then
		onButton(slot0_1, slot6, function ()
			slot0_1:emit(FormationMediator.ON_SELECT_COMMANDER, slot2_1, slot0_1.fleet.id)
		end, SFX_PANEL)
		onButton(slot0_1, slot5, function ()
			slot0_1:emit(FormationMediator.ON_SELECT_COMMANDER, slot2_1, slot0_1.fleet.id)
		end, SFX_PANEL)
	end

	setActive(slot5, not slot3)
	setActive(slot6, slot3)
end

slot0_0.OpenRecordPanel = function(slot0)
	setActive(slot0.descFrameTF, false)
	setActive(slot0.recordPanel, true)
end

slot0_0.updateRecordPanel = function(slot0_1)
	local slot7, slot1_1
	slot1_1 = slot0_1.fleet:getCommanders()

	for slot5, slot6 in ipairs(slot0_1.recordCommanders) do
		slot7 = slot1_1[slot5]

		slot0_1:updateCommander(slot6, slot5, slot7)
		slot0_1:updateSkillTF(slot7, slot0_1.reocrdSkills[slot5])
	end

	slot0_1.recordList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdatePrefabFleet(slot0_1.prefabFleets[slot1 + 1], slot2, slot1_1)
		end
	end)
	slot0_1.recordList:align(#slot0_1.prefabFleets)
end

slot0_0.UpdatePrefabFleet = function(slot0_1, slot1_1, slot2, slot3)
	local slot7, slot13, slot4_1, slot5_1
	slot4_1 = slot2:Find("fleet_name")
	slot5_1 = slot1_1:getName()

	onInputEndEdit(slot0_1, slot4_1, function ()
		local slot0
		slot0 = getInputText(slot4_1)

		slot0_1:emit(FormationMediator.COMMANDER_FORMATION_OP, {
			FleetType = LevelUIConst.FLEET_TYPE_SELECT,
			data = {
				type = LevelUIConst.COMMANDER_OP_RENAME,
				id = slot1_1.id,
				str = slot0,
				onFailed = function ()
					setInputText(slot4_1, slot5_1)
				end
			},
			fleetId = slot0_1.fleet.id
		})
	end)
	setInputText(slot4_1, slot5_1)
	onButton(slot0_1, slot2:Find("use_btn"), function ()
		slot0_1:emit(FormationMediator.COMMANDER_FORMATION_OP, {
			FleetType = LevelUIConst.FLEET_TYPE_SELECT,
			data = {
				type = LevelUIConst.COMMANDER_OP_USE_PREFAB,
				id = slot1_1.id
			},
			fleetId = slot0_1.fleet.id
		})
		slot0_1:CloseRecordPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("record_btn"), function ()
		slot0_1:emit(FormationMediator.COMMANDER_FORMATION_OP, {
			FleetType = LevelUIConst.FLEET_TYPE_SELECT,
			data = {
				type = LevelUIConst.COMMANDER_OP_RECORD_PREFAB,
				id = slot1_1.id
			},
			fleetId = slot0_1.fleet.id
		})
	end, SFX_PANEL)

	slot7 = {
		slot2:Find("commander1/skill_info"),
		slot2:Find("commander2/skill_info")
	}

	for slot11, slot12 in ipairs({
		slot2:Find("commander1/frame/info"),
		slot2:Find("commander2/frame/info")
	}) do
		slot13 = slot1_1:getCommanderByPos(slot11)

		slot0_1:updateCommander(slot12, slot11, slot13)
		slot0_1:updateSkillTF(slot13, slot7[slot11])
	end
end

slot0_0.CloseRecordPanel = function(slot0)
	setActive(slot0.descFrameTF, true)
	setActive(slot0.recordPanel, false)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		LeanTween.cancel(go(slot0.samllTF))
		LeanTween.cancel(go(slot0.descFrameTF))

		if isActive(slot0.descPanel) then
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
		end
	end
end

return slot0_0
