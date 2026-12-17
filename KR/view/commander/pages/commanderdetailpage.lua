local slot0_0
slot0_0 = class("CommanderDetailPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderDetailUI"
end

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
	slot0:Load()
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(CommanderCatScene.EVENT_CLOSE_DESC, function (slot0)
		triggerToggle(slot0_1.skillBtn, false)
		triggerToggle(slot0_1.additionBtn, false)
		triggerToggle(slot0_1.otherBtn, false)
	end)
	slot0_1:bind(CommanderCatScene.EVENT_FOLD, function (slot0, slot1)
		triggerToggle(slot0_1.skillBtn, false)
		triggerToggle(slot0_1.additionBtn, false)
		triggerToggle(slot0_1.otherBtn, false)

		if slot1 then
			LeanTween.moveY(rtf(slot0_1.commanderInfo), -400, 0.5)
		else
			LeanTween.moveY(rtf(slot0_1.commanderInfo), 71, 0.5)
		end
	end)
	slot0_1:bind(CommanderCatScene.EVENT_PREVIEW, function (slot0, slot1)
		slot0_1:UpdatePreView(slot1)
	end)
	slot0_1:bind(CommanderCatScene.EVENT_PREVIEW_REVERSE, function (slot0, slot1, slot2)
		slot0_1:UpdateReversePreView(slot1, slot2)
	end)
	slot0_1:bind(CommanderCatScene.EVENT_PREVIEW_PLAY, function (slot0, slot1, slot2)
		triggerToggle(slot0_1.skillBtn, true)
		triggerToggle(slot0_1.otherBtn, not (not slot1 or #slot1 <= 0 or slot2))
		triggerToggle(slot0_1.additionBtn, false)
		setToggleEnabled(slot0_1.additionBtn, false)
		slot0_1:UpdatePreViewWithOther(slot1)
	end)
	slot0_1:bind(CommanderCatScene.EVENT_PREVIEW_ADDITION, function (slot0, slot1)
		triggerToggle(slot0_1.skillBtn, true)
		triggerToggle(slot0_1.additionBtn, true)
		slot0_1:UpdatePreviewAddition(slot1)
	end)
	slot0_1:bind(CommanderCatDockPage.ON_SORT, function (slot0, slot1)
		slot0_1:OnSort(slot1)
	end)
end

slot0_0.OnLoaded = function(slot0)
	slot0.statement = slot0._tf:Find("detail/statement")
	slot0.statement.localScale = Vector3(1, 0, 1)
	slot0.talentSkill = slot0._tf:Find("detail/talent_skill")
	slot1 = slot0.talentSkill:Find("talent/content")
	slot0.talentList = UIItemList.New(slot1, slot1:GetChild(0))
	slot0.abilityAdditionTF = slot0.statement:Find("atttrs/content")
	slot0.talentAdditionTF = slot0.statement:Find("talents/scroll/content")
	slot0.talentAdditionList = UIItemList.New(slot0.talentAdditionTF, slot0.talentAdditionTF:GetChild(0))
	slot0.skillIcon = slot0.talentSkill:Find("skill/icon/Image")
	slot0.lockTF = slot0._tf:Find("info/lock")
	slot0.commanderInfo = slot0._tf:Find("info")
	slot0.expPanel = slot0.commanderInfo:Find("exp")
	slot0.commanderLevelTxt = slot0.commanderInfo:Find("exp/level"):GetComponent(typeof(Text))
	slot0.commanderExpImg = slot0.commanderInfo:Find("exp/Image"):GetComponent(typeof(Image))
	slot0.commanderNameTxt = slot0.commanderInfo:Find("name_bg/mask/Text"):GetComponent("ScrollText")
	slot0.modifyNameBtn = slot0.commanderInfo:Find("name_bg/modify")

	setActive(slot0.modifyNameBtn, pg.gameset.commander_rename_open.key_value == 1)

	slot0.line = slot0.commanderInfo:Find("line")
	slot0.fleetnums = slot0.commanderInfo:Find("line/numbers")
	slot0.fleetTF = slot0.commanderInfo:Find("line/fleet")
	slot0.subTF = slot0.commanderInfo:Find("line/sub_fleet")
	slot0.leisureTF = slot0.commanderInfo:Find("line/leisure")
	slot0.labelInBattleTF = slot0.commanderInfo:Find("line/inbattle")
	slot0.rarityImg = slot0.commanderInfo:Find("rarity"):GetComponent(typeof(Image))
	slot0.abilityTF = slot0.commanderInfo:Find("ablitys")
	slot0.skillBtn = slot0.commanderInfo:Find("skill_btn")
	slot0.additionBtn = slot0.commanderInfo:Find("addition_btn")
	slot0.otherBtn = slot0.commanderInfo:Find("other_btn")
	slot0.otherCommanderNameTxt = slot0._tf:Find("detail/other/name/Text"):GetComponent(typeof(Text))
	slot0.otherCommanderSkillImg = slot0._tf:Find("detail/other/skill/Image")
	slot0.otherCommanderTalentList = UIItemList.New(slot0._tf:Find("detail/other/talent"), slot0._tf:Find("detail/other/talent/tpl"))
	slot0.otherCommanderDescTxt = slot0._tf:Find("detail/other/desc/mask/Text"):GetComponent(typeof(ScrollText))
	slot0.blurPanel = slot0._parentTf.parent
	slot0.blurPanelParent = slot0.blurPanel.parent
	slot0.renamePanel = CommanderRenamePage.New(pg.UIMgr.GetInstance().OverlayMain, slot0.event)

	setText(slot0._tf:Find("detail/statement/atttrs/title/Text"), i18n("commander_subtile_ablity"))
	setText(slot0._tf:Find("detail/statement/talents/title/Text"), i18n("commander_subtile_talent"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:RegisterEvent()

	slot0_1.isOnAddition = false
	slot0_1.isOnSkill = false

	onToggle(slot0_1, slot0_1.skillBtn, function (slot0)
		slot0_1.isOnSkill = slot0

		slot0_1:Blur()

		if slot0 then
			slot0_1:emit(CommanderCatScene.EVENT_OPEN_DESC)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.additionBtn, function (slot0)
		slot0_1.isOnAddition = slot0
		slot0_1.statement.localScale = slot0 and Vector3(1, 1, 1) or Vector3(1, 0, 1)

		slot0_1:Blur()

		if slot0 then
			slot0_1:emit(CommanderCatScene.EVENT_OPEN_DESC)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.otherBtn, function (slot0)
		slot0_1.isOnOther = slot0

		slot0_1:Blur()

		if slot0 then
			slot0_1:emit(CommanderCatScene.EVENT_OPEN_DESC)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.modifyNameBtn, function ()
		local slot0
		slot0 = slot0_1.commanderVO

		if not slot0:canModifyName() then
			slot0_1.contextData.msgBox:ExecuteAction("Show", {
				content = i18n("commander_rename_coldtime_tip", slot0:getRenameTimeDesc())
			})
		else
			slot0_1.renamePanel:ExecuteAction("Show", slot0)
		end
	end, SFX_PANEL)
end

slot0_0.Update = function(slot0, slot1, slot2)
	slot0.commanderVO = slot1

	slot0:UpdateInfo()
	slot0:UpdateTalents()
	slot0:UpdateSkills()
	slot0:UpdateAbilityAddition()
	slot0:UpdateTalentAddition()
	slot0:UpdateAbilitys()
	slot0:UpdateLockState()
	slot0:UpdateLevel()
	slot0:UpdateStyle(slot2)
	slot0._tf:SetAsFirstSibling()
	slot0:Show()
end

slot0_0.UpdateLockState = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.commanderVO:getLock()

	setActive(slot0_1.lockTF:Find("image"), slot1_1 == 0)
	onButton(slot0_1, slot0_1.lockTF, function ()
		slot0_1:emit(CommanderCatMediator.LOCK, slot0_1.commanderVO.id, 1 - slot1_1)
	end, SFX_PANEL)
end

slot0_0.UpdateStyle = function(slot0, slot1)
	if slot1 then
		triggerToggle(slot0.skillBtn, true)
		triggerToggle(slot0.additionBtn, true)
		setActive(slot0.lockTF, false)
	end

	setButtonEnabled(slot0.modifyNameBtn, not slot1)
end

slot0_0.UpdateInfo = function(slot0)
	local slot2, slot3, slot1_1
	slot1_1 = slot0.commanderVO
	slot2 = Commander.rarity2Print(slot1_1:getRarity())

	if slot0.rarityPrint ~= slot2 then
		LoadImageSpriteAsync("CommanderRarity/" .. slot2, "", slot0.rarityImg, true)

		slot0.rarityPrint = slot2
	end

	eachChild(slot0.fleetnums, function (slot0)
		setActive(slot0, go(slot0).name == tostring(slot1_1.fleetId or ""))
	end)

	slot3 = slot1_1.fleetId
	slot3 = slot3 and not slot1_1.inBattle and slot1_1.sub
	slot0.line.sizeDelta = Vector2(slot3 and 260 or 200, slot0.line.sizeDelta.y)

	setActive(slot0.subTF, slot3)
	setActive(slot0.fleetTF, slot1_1.fleetId and not slot1_1.inBattle and not slot1_1.sub)
	setActive(slot0.leisureTF, not slot1_1.inFleet and not slot1_1.inBattle)
	setActive(slot0.labelInBattleTF, slot1_1.inBattle)
	slot0.commanderNameTxt:SetText(slot0.commanderVO:getName(defaultValue(slot0.forceDefaultName, false)))
end

slot0_0.OnSort = function(slot0, slot1)
	slot3 = not slot1
	slot0.forceDefaultName = slot3

	slot0.commanderNameTxt:SetText(slot0.commanderVO:getName(slot3))
end

slot0_0.UpdatePreView = function(slot0, slot1)
	slot0:UpdateAbilitys(slot1)
	slot0:UpdatePreviewAddition(slot1)
	slot0:UpdateLevel(slot1)
end

slot0_0.UpdateReversePreView = function(slot0, slot1, slot2)
	slot0:_UpdateAbilitys(slot2, slot1)
	slot0:_UpdateAbilityAddition(slot2, slot1)
	slot0:_UpdateTalentAddition(slot2)
	slot0:UpdateLevel(slot2)
end

slot0_0.UpdatePreViewWithOther = function(slot0, slot1)
	if not slot1 or #slot1 <= 0 then
		return
	end

	slot2 = Clone(slot0.commanderVO)

	slot2:addExp(CommanderCatUtil.GetSkillExpAndCommanderExp(slot2, slot1))
	slot0:UpdateOtherCommander(getProxy(CommanderProxy):getCommanderById(slot1[#slot1]))
	slot0:UpdateLevel(slot2)
	slot0:UpdateAbilitys(slot2)
end

slot0_0.UpdatePreviewAddition = function(slot0, slot1)
	slot0:UpdateAbilityAddition(slot1)
	slot0:UpdateTalentAddition()
end

slot0_0.UpdateOtherCommander = function(slot0_1, slot1_1)
	local slot4_1
	slot0_1.otherCommanderNameTxt.text = slot1_1:getName()
	slot4_1 = slot1_1:GetDisplayTalents()

	GetImageSpriteFromAtlasAsync("commanderskillicon/" .. slot1_1:getSkills()[1]:getConfig("icon"), "", slot0_1.otherCommanderSkillImg)
	slot0_1.otherCommanderTalentList:make(function (slot0, slot1, slot2)
		local slot6
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			setText(slot2:Find("Text"), "")

			slot3_2 = slot4_1[slot1 + 1]

			if slot3_2 then
				slot0_1:UpdateTalent(slot1_1, slot3_2, slot2)
				onToggle(slot0_1, slot2, function (slot0)
					if slot0 then
						slot0_1.otherCommanderDescTxt:SetText(slot3_2:getConfig("desc"))
					end
				end, SFX_PANEL)

				if slot1 == 0 then
					triggerToggle(slot2, true)
				end
			end

			setActive(slot2:Find("empty"), slot3_2 == nil)

			slot2:GetComponent(typeof(Image)).enabled = slot3_2 ~= nil
			slot6 = slot2

			setActive(slot2.Find(slot6, "lock"), slot3_2 and not slot1_1:IsLearnedTalent(slot3_2.id))
		end
	end)
	slot0_1.otherCommanderTalentList:align(5)
end

slot0_0.UpdateLevel = function(slot0, slot1)
	local slot2
	slot2 = slot1 or slot0.commanderVO
	slot0.commanderLevelTxt.text = setColorStr("LV." .. slot2.level, slot1 and slot0.commanderVO.level < slot1.level and COLOR_GREEN or COLOR_WHITE)

	if slot2:isMaxLevel() then
		slot0.commanderExpImg.fillAmount = 1
	else
		slot0.commanderExpImg.fillAmount = slot2.exp / slot2:getNextLevelExp()
	end
end

slot0_0.UpdateAbilitys = function(slot0, slot1)
	slot0:_UpdateAbilitys(slot0.commanderVO, slot1)
end

slot0_0._UpdateAbilitys = function(slot0, slot1, slot2)
	local slot4, slot11
	slot3 = slot1:getAbilitys()
	slot4 = nil

	if slot2 then
		slot4 = slot2:getAbilitys()
	end

	for slot8, slot9 in pairs(slot3) do
		slot10 = slot0.abilityTF:Find(slot8)
		slot11 = nil

		if slot4 then
			slot11 = slot4[slot8].value - slot9.value

			if slot11 <= 0 then
				slot11 = nil
			end
		end

		setText(slot10:Find("add/base"), slot9.value)
		setText(slot10:Find("add"), slot11 and setColorStr("+" .. slot11, COLOR_GREEN) or " ")
	end
end

slot0_0.UpdateAbilityAddition = function(slot0, slot1)
	slot0:_UpdateAbilityAddition(slot0.commanderVO, slot1)
end

slot0_0._UpdateAbilityAddition = function(slot0, slot1, slot2)
	local slot4, slot5, slot11, slot13
	slot3 = slot1:getAbilitysAddition()
	slot4 = nil

	if slot2 then
		slot4 = slot2:getAbilitysAddition()
	end

	slot5 = 0

	for slot9, slot10 in pairs(slot3) do
		if slot10 > 0 then
			slot11 = slot0.abilityAdditionTF:GetChild(slot5)

			GetImageSpriteFromAtlasAsync("attricon", slot9, slot11:Find("bg/icon"), false)
			setText(slot11:Find("bg/name"), AttributeType.Type2Name(slot9))

			slot12 = string.format("%0.3f", slot10)

			setText(slot11:Find("bg/value"), "+" .. math.floor(slot10 * 1000) / 1000 .. "%")

			slot13 = slot4 and slot4[slot9]
			slot13 = slot13 or slot10

			setActive(slot11:Find("up"), slot13 < slot10)
			setActive(slot11:Find("down"), slot10 < slot13)

			slot5 = slot5 + 1
		end
	end
end

slot0_0.UpdateTalents = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.commanderVO
	slot2_1 = slot1_1:GetDisplayTalents()

	slot0_1.talentList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTalent(slot1_1, slot2_1[slot1 + 1], slot2)
		end
	end)
	slot0_1.talentList:align(#slot2_1)
end

slot0_0.UpdateTalent = function(slot0_1, slot1, slot2_1, slot3)
	setText(slot3:Find("Text"), slot2_1:getConfig("name"))
	GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot2_1:getConfig("icon"), "", slot3)

	if slot3:GetComponent(typeof(Button)) then
		onButton(slot0_1, slot3, function ()
			slot0_1.contextData.treePanel:ExecuteAction("Show", slot2_1)
		end, SFX_PANEL)
	end

	setActive(slot3:Find("lock"), not slot1:IsLearnedTalent(slot2_1.id))
end

slot0_0.UpdateTalentAddition = function(slot0)
	slot0:_UpdateTalentAddition(slot0.commanderVO)
end

slot0_0._UpdateTalentAddition = function(slot0, slot1)
	local slot2, slot3_1
	slot2 = nil
	slot3_1 = _.values(slot1:getTalentsDesc())

	slot0.talentAdditionList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			setScrollText(findTF(slot2, "bg/name_mask/name"), slot3.name)
			setText(slot2:Find("bg/value"), (slot3.value > 0 and "+" or "") .. slot3.value .. (slot3.type == CommanderConst.TALENT_ADDITION_RATIO and "%" or ""))
			setActive(slot2:Find("up"), false)
			setActive(slot2:Find("down"), false)

			slot2:Find("bg"):GetComponent(typeof(Image)).enabled = slot1 % 2 ~= 0
		end
	end)
	slot0.talentAdditionList:align(#slot3_1)
end

slot0_0.UpdateSkills = function(slot0_1)
	local slot1, slot3_1
	slot1 = slot0_1.commanderVO
	slot3_1 = slot1:getSkills()[1]

	GetImageSpriteFromAtlasAsync("commanderskillicon/" .. slot3_1:getConfig("icon"), "", slot0_1.skillIcon)
	onButton(slot0_1, slot0_1.skillIcon, function ()
		slot0_1:emit(CommanderCatMediator.SKILL_INFO, slot3_1)
	end, SFX_PANEL)
end

slot0_0.CanBack = function(slot0)
	if slot0.renamePanel and slot0.renamePanel:GetLoaded() and slot0.renamePanel:isShowing() then
		slot0.renamePanel:Hide()

		return false
	end

	return true
end

slot0_0.OnDestroy = function(slot0)
	if slot0.isBlur then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.blurPanel, slot0.blurPanelParent)
	end

	if slot0.renamePanel then
		slot0.renamePanel:Destroy()

		slot0.renamePanel = nil
	end
end

slot0_0.Blur = function(slot0)
	if slot0.isOnAddition or slot0.isOnSkill or slot0.isOnOther then
		slot0.isBlur = true

		pg.UIMgr.GetInstance():BlurPanel(slot0.blurPanel)
	else
		slot0.isBlur = false

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.blurPanel, slot0.blurPanelParent)
	end
end

return slot0_0
