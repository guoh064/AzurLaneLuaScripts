local slot0_0
slot0_0 = class("LevelCMDFormationView", import("..base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "LevelCommanderView"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"attricon",
		"weaponframes"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getLevelCMDFormationViewResList = function(slot0, slot1, slot2)
	local slot3_1, slot4_1
	slot3_1 = {}

	slot4_1 = function(slot0)
		local slot1, slot2, slot3
		if not slot0 then
			return
		end

		slot1 = slot0:getPainting()

		if noEmptyStr(slot1) then
			table.insert(slot3_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Commander.CommanderHrz, slot1))
		end

		slot3 = slot0
		slot2 = slot0.getSkills(slot3)[1]
		slot3 = slot2 and slot2:getConfig("icon")

		if noEmptyStr(slot3) then
			table.insert(slot3_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Commander.CommanderSkillIcon, slot3))
		end
	end

	if slot1 then
		_.each(slot1:getCommanders(), slot4_1)
	end

	_.each(slot2 or {}, function (slot0)
		if slot0 then
			for slot4 = 1, CommanderConst.MAX_FORMATION_POS do
				slot4_1(slot0:getCommanderByPos(slot4))
			end
		end
	end)

	return slot3_1
end

slot0_0.downloadLevelCMDFormationViewResList = function(slot0_1, slot1, slot2, slot3_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getLevelCMDFormationViewResList(slot1, slot2), function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot3_1()
	end)
end

slot0_0.OnInit = function(slot0)
	slot0:InitUI()
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	slot0.callback = nil
end

slot0_0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0_0.Hide = function(slot0)
	setActive(slot0._go, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.InitUI = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.descFrameTF = slot1:Find("frame")
	slot1 = slot0_1.descFrameTF
	slot0_1.descPos1 = slot1:Find("commander1/frame/info")
	slot1 = slot0_1.descFrameTF
	slot0_1.descPos2 = slot1:Find("commander2/frame/info")
	slot1 = slot0_1.descFrameTF
	slot0_1.skillTFPos1 = slot1:Find("commander1/skill_info")
	slot1 = slot0_1.descFrameTF
	slot0_1.skillTFPos2 = slot1:Find("commander2/skill_info")
	slot2 = slot0_1.descFrameTF
	slot3 = slot0_1.descFrameTF
	slot0_1.abilitysTF = UIItemList.New(slot2:Find("atttr_panel/abilitys/mask/content"), slot3:Find("atttr_panel/abilitys/mask/content/attr"))
	slot2 = slot0_1.descFrameTF
	slot3 = slot0_1.descFrameTF
	slot0_1.talentsTF = UIItemList.New(slot2:Find("atttr_panel/talents/mask/content"), slot3:Find("atttr_panel/talents/mask/content/attr"))
	slot1 = slot0_1._tf
	slot0_1.abilityArr = slot1:Find("frame/atttr_panel/abilitys/arr")
	slot1 = slot0_1._tf
	slot0_1.talentsArr = slot1:Find("frame/atttr_panel/talents/arr")
	slot1 = slot0_1.descFrameTF
	slot0_1.restAllBtn = slot1:Find("rest_all")
	slot1 = slot0_1.descFrameTF
	slot0_1.quickBtn = slot1:Find("quick_btn")
	slot1 = slot0_1._tf
	slot0_1.recordPanel = slot1:Find("record_panel")
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot0_1.recordCommanders = {
		slot2:Find("current/commanders/commander1/frame/info"),
		slot2:Find("current/commanders/commander2/frame/info")
	}
	slot2 = slot0_1.recordPanel
	slot2 = slot0_1.recordPanel
	slot0_1.reocrdSkills = {
		slot2:Find("current/commanders/commander1/skill_info"),
		slot2:Find("current/commanders/commander2/skill_info")
	}
	slot2 = slot0_1.recordPanel
	slot3 = slot0_1.recordPanel
	slot0_1.recordList = UIItemList.New(slot2:Find("record/content"), slot3:Find("record/content/commanders"))

	onButton(slot0_1, slot0_1.restAllBtn, function ()
		slot0_1.callback({
			type = LevelUIConst.COMMANDER_OP_REST_ALL
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.quickBtn, function ()
		slot0_1:OpenRecordPanel()
	end, SFX_PANEL)

	slot3 = slot0_1.recordPanel

	onButton(slot0_1, slot3:Find("back"), function ()
		slot0_1:CloseRecordPanel()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.setCallback = function(slot0, slot1)
	slot0.callback = slot1
end

slot0_0.update = function(slot0_1, slot1_1, slot2_1)
	slot0_1:downloadLevelCMDFormationViewResList(slot1_1, slot2_1, function ()
		slot0_1:updateFleet(slot1_1)
		slot0_1:updatePrefabs(slot2_1)
	end)
end

slot0_0.updateFleet = function(slot0, slot1)
	slot0.fleet = slot1

	slot0:updateDesc()
	slot0:updateRecordFleet()
end

slot0_0.updatePrefabs = function(slot0, slot1)
	slot0.prefabFleets = slot1

	slot0:updateRecordPanel()
end

slot0_0.updateRecordFleet = function(slot0)
	slot1 = slot0.fleet:getCommanders()

	for slot5, slot6 in ipairs(slot0.recordCommanders) do
		slot7 = slot1[slot5]

		slot0:updateCommander(slot6, slot5, slot7)
		slot0:updateSkillTF(slot7, slot0.reocrdSkills[slot5])
	end
end

slot0_0.updateRecordPanel = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.fleet:getCommanders()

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

		slot0_1.callback({
			type = LevelUIConst.COMMANDER_OP_RENAME,
			id = slot1_1.id,
			str = slot0,
			onFailed = function ()
				setInputText(slot4_1, slot5_1)
			end
		})
	end)
	setInputText(slot4_1, slot5_1)
	onButton(slot0_1, slot2:Find("use_btn"), function ()
		slot0_1.callback({
			type = LevelUIConst.COMMANDER_OP_USE_PREFAB,
			id = slot1_1.id
		})
		slot0_1:CloseRecordPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("record_btn"), function ()
		slot0_1.callback({
			type = LevelUIConst.COMMANDER_OP_RECORD_PREFAB,
			id = slot1_1.id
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

slot0_0.updateDesc = function(slot0)
	slot1 = slot0.fleet:getCommanders()

	for slot5 = 1, CommanderConst.MAX_FORMATION_POS do
		slot6 = slot1[slot5]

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
			setText(slot2:Find("Text"), string.format("%0.3f", slot3.value) .. "%")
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
			setText(slot2:Find("Text"), slot3.value .. (slot3.type == CommanderConst.TALENT_ADDITION_RATIO and "%" or ""))
			setImageAlpha(slot2:Find("bg"), slot1 % 2)
		end
	end)
	slot0.talentsTF:align(#slot2_1)
	setActive(slot0.talentsArr, #slot2_1 > 4)
end

slot0_0.updateSkillTF = function(slot0_1, slot1, slot2)
	setActive(slot2, slot1)

	if slot1 then
		local slot3_1
		slot3_1 = slot1:getSkills()[1]

		GetImageSpriteFromAtlasAsync("CommanderSkillIcon/" .. slot3_1:getConfig("icon"), "", slot2:Find("icon"))
		setText(slot2:Find("level"), "Lv." .. slot3_1:getLevel())
		onButton(slot0_1, slot2, function ()
			slot0_1.callback({
				type = LevelUIConst.COMMANDER_OP_SHOW_SKILL,
				skill = slot3_1
			})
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
			slot0_1.callback({
				type = LevelUIConst.COMMANDER_OP_ADD,
				pos = slot2_1
			})
		end, SFX_PANEL)
		onButton(slot0_1, slot5, function ()
			slot0_1.callback({
				type = LevelUIConst.COMMANDER_OP_ADD,
				pos = slot2_1
			})
		end, SFX_PANEL)
	end

	setActive(slot5, not slot3)
	setActive(slot6, slot3)
end

slot0_0.OpenRecordPanel = function(slot0)
	setActive(slot0.descFrameTF, false)
	setActive(slot0.recordPanel, true)
end

slot0_0.CloseRecordPanel = function(slot0)
	setActive(slot0.descFrameTF, true)
	setActive(slot0.recordPanel, false)
end

return slot0_0
