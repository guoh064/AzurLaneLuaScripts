local slot0_0
slot0_0 = class("MetaCharacterTacticsLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "MetaCharacterTacticsUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot13
	slot1 = {
		"ui/metacharactertacticsui",
		"ui/iconcolorful"
	}
	slot2 = {}
	slot3 = {}
	slot4 = slot0.contextData.shipID
	slot5 = slot4 and getProxy(BayProxy):getShipById(slot4)

	if slot5 then
		slot6 = slot5:getMetaCharacter()

		if slot6 then
			slot7, slot8 = MetaCharacterConst.GetMetaCharacterPaintPath(slot6.id, true)

			table.insert(slot2, slot7)
		end

		for slot11, slot12 in ipairs(MetaCharacterConst.getTacticsSkillIDListByShipConfigID(slot5.configId)) do
			slot13 = getSkillConfig(slot12)

			if slot13 and slot13.icon then
				table.insert(slot3, ResPathSupport.CombinePath("skillicon", slot13.icon))
			end
		end
	end

	return ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), slot1, slot2, slot3)
end

slot0_0.init = function(slot0)
	slot0:initUITextTips()
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:updateRedTag()
	slot0:updateShipImg()
	slot0:updateNamePanel()
	slot0:updateChar()
	slot0:updateSkillListPanel()
	slot0:enablePartialBlur()

	if slot0.contextData.isMainOpen then
		slot0.contextData.isMainOpen = nil

		slot0:moveShipImg(true)
	end

	slot0:moveRightPanel()
end

slot0_0.willExit = function(slot0)
	slot0:moveShipImg(false)
	slot0:recycleChar()
	slot0:disablePartialBlur()
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.skillUnlockPanel) then
		slot0:closeUnlockSkillPanel()

		return
	else
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	end
end

slot0_0.initUITextTips = function(slot0)
	setText(slot0._tf:Find("ExpPanel"):Find("ExpEveryDay"), i18n("meta_exp_per_day"))
	setText(slot0._tf:Find("TaskPanel/StudySkillTip/TipText"), i18n("meta_skill_unlock"))
end

slot0_0.initData = function(slot0)
	slot0.metaCharacterProxy = getProxy(MetaCharacterProxy)
	slot0.bayProxy = getProxy(BayProxy)
	slot0.shipPrefab = nil
	slot0.shipModel = nil
	slot0.curMetaShipID = slot0.contextData.shipID
	slot0.curShipVO = nil
	slot0.curMetaCharacterVO = nil

	slot0:updateData()

	slot0.skillBtnList = {}
	slot0.curUnlockSkillID = nil
	slot0.curUnlockMaterialID = nil
	slot0.curUnlockMaterialNeedCount = nil
end

slot0_0.updateData = function(slot0)
	slot0.curShipVO = slot0.bayProxy:getShipById(slot0.curMetaShipID)
	slot0.curMetaCharacterVO = slot0.curShipVO:getMetaCharacter()
end

slot0_0.setTacticsData = function(slot0, slot1)
	slot0.doubleExpValue = slot1.doubleExp
	slot0.normalExpValue = slot1.normalExp
	slot0.curSkillID = slot1.curSkillID
	slot0.switchCountLeft = slot1.switchCount
	slot0.taskInfoTable = slot1.taskInfoTable
	slot0.skillExpTable = slot1.skillExpTable
	slot1 = nil
end

slot0_0.switchTacticsSkillData = function(slot0, slot1, slot2)
	slot0.curSkillID = slot1
	slot0.switchCountLeft = slot2
end

slot0_0.levelupTacticsSkillData = function(slot0, slot1, slot2)
	slot0.skillExpTable[slot1] = 0
	slot0.switchCountLeft = slot2

	slot0:clearTaskInfo()
end

slot0_0.updateSkillExp = function(slot0, slot1, slot2)
	slot0.skillExpTable[slot1] = slot2
end

slot0_0.clearTaskInfo = function(slot0, slot1)
	slot0.taskInfoTable[slot1] = {}
end

slot0_0.initUI = function(slot0)
	slot0.shipImg = slot0._tf:Find("ShipImg")
	slot0.nameTF = slot0._tf:Find("NamePanel")
	slot0.nameScrollText = slot0.nameTF:Find("NameMask/NameText")
	slot0.shipTypeImg = slot0.nameTF:Find("TypeImg")
	slot0.enNameText = slot0.nameTF:Find("NameENText")
	slot0.nameTFStarUIList = UIItemList.New(slot0.nameTF:Find("StarContainer"), slot0.nameTF:Find("StarTpl"))
	slot0.expPanel = slot0._tf:Find("ExpPanel")
	slot0.expText = slot0.expPanel:Find("ExpText")
	slot0.expDoubleTag = slot0.expText:Find("DoubleTag")
	slot0.taskPanel = slot0._tf:Find("TaskPanel")
	slot0.qCharContainer = slot0.taskPanel:Find("QChar")
	slot0.taskTpl = slot0.taskPanel:Find("TaskTpl")
	slot0.taskScrollTF = slot0.taskPanel:Find("ScrollView")
	slot0.taskTplContainer = slot0.taskPanel:Find("ScrollView/Viewport/Content")
	slot0.taskScrollBar = slot0.taskPanel:Find("ScrollView/Scrollbar Vertical")
	slot0.taskUIItemList = UIItemList.New(slot0.taskTplContainer, slot0.taskTpl)
	slot0.skillInfoPanel = slot0.taskPanel:Find("SkillInfo")
	slot0.curSkillIcon = slot0.skillInfoPanel:Find("Skill/Icon")
	slot0.curSkillNameScrollText = slot0.skillInfoPanel:Find("NameMask/Name")
	slot0.curSkillLevelText = slot0.skillInfoPanel:Find("LevelInfo/CurLevel")
	slot0.nextSkillLevelText = slot0.skillInfoPanel:Find("LevelInfo/NextLevel")
	slot0.curSkillDescText = slot0.skillInfoPanel:Find("DescView/Viewport/SkillDesc")
	slot0.curSkillProgressText = slot0.skillInfoPanel:Find("ExpProgress/Text")
	slot0.curSkillProgressSlider = slot0.skillInfoPanel:Find("ExpSlider")
	slot0.curSkillQuickBtn = slot0.skillInfoPanel:Find("QuickBtn")
	slot0.studySkillTip = slot0.taskPanel:Find("StudySkillTip")
	slot0.startSkillTip = slot0.taskPanel:Find("StartLearn")
	slot0.maxSkillTip = slot0.taskPanel:Find("SkillMax")
	slot0.studySkillBtn = slot0.startSkillTip:Find("StartLearnBtn")
	slot0.skillPanel = slot0._tf:Find("SkillPanel")
	slot0.skillTpl = slot0.skillPanel:Find("SkillTpl")
	slot0.skillContainer = slot0.skillPanel:Find("Skills/Content")
	slot0.skillUIItemList = UIItemList.New(slot0.skillContainer, slot0.skillTpl)
	slot0.skillUnlockPanel = slot0._tf:Find("SkillLearnBox")
	slot0.skillUnlockPanelBG = slot0.skillUnlockPanel:Find("BG")
	slot0.skillUnlockPanelTipText = slot0.skillUnlockPanel:Find("Box/TipText")
	slot0.skillUnlockPanelCancelBtn = slot0.skillUnlockPanel:Find("Box/Btns/CancenBtn")
	slot0.skillUnlockPanelConfirmBtn = slot0.skillUnlockPanel:Find("Box/Btns/ConfirmBtn")
	slot0.materialTpl = slot0.skillUnlockPanel:Find("Box/Material")
	slot0.materialTplContainer = slot0.skillUnlockPanel:Find("Box/MaterialContainer")
	slot0.materialUIItemList = UIItemList.New(slot0.materialTplContainer, slot0.materialTpl)
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.skillUnlockPanelBG, function ()
		slot0_1:closeUnlockSkillPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skillUnlockPanelCancelBtn, function ()
		slot0_1:closeUnlockSkillPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skillUnlockPanelConfirmBtn, function ()
		local slot1, slot2
		if not slot0_1.curUnlockMaterialID then
			pg.TipsMgr.GetInstance():ShowTips(i18n("meta_unlock_skill_select"))

			return
		elseif getProxy(BagProxy):getItemCountById(slot0_1.curUnlockMaterialID) < slot0_1.curUnlockMaterialNeedCount then
			pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))
		else
			slot1 = 0
			slot2 = 0

			for slot8, slot9 in ipairs(slot0_1:getMetaSkillTacticsConfigBySkillID(slot0_1.curUnlockSkillID, 1).skill_unlock) do
				if slot0_1.curUnlockMaterialID == slot9[2] then
					slot1 = slot8
					slot2 = slot9[3]

					break
				end
			end

			pg.m02:sendNotification(GAME.TACTICS_META_UNLOCK_SKILL, {
				shipID = slot0_1.curMetaShipID,
				skillID = slot0_1.curUnlockSkillID,
				materialIndex = slot1,
				materialInfo = {
					id = slot0_1.curUnlockMaterialID,
					count = slot2
				}
			})
		end
	end, SFX_PANEL)
end

slot0_0.updateRedTag = function(slot0)
	slot0.metaCharacterProxy:updateRedTag(slot0.curMetaCharacterVO.id)
end

slot0_0.updateShipImg = function(slot0)
	slot1, slot2 = MetaCharacterConst.GetMetaCharacterPaintPath(slot0.curMetaCharacterVO.id, true)

	setImageSprite(slot0.shipImg, LoadSprite(slot1, slot2), true)

	slot4 = MetaCharacterConst.UIConfig[slot0.curMetaCharacterVO.id]

	setLocalPosition(slot0.shipImg, {
		x = slot4[7],
		y = slot4[8]
	})
	setLocalScale(slot0.shipImg, {
		x = slot4[3],
		y = slot4[4]
	})
end

slot0_0.updateNamePanel = function(slot0)
	local slot1, slot2, slot6, slot7_1
	slot1 = slot0.curShipVO
	slot2 = slot0.curMetaCharacterVO

	setScrollText(slot0.nameScrollText, slot1:getName())
	setImageSprite(slot0.shipTypeImg, LoadSprite("shiptype", slot1:getShipType()))
	setText(slot0.enNameText, slot1:getConfig("english_name"))

	slot6 = slot1:getMaxStar()
	slot7_1 = slot1:getStar()

	slot0.nameTFStarUIList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("empty")

			setActive(slot2:Find("on"), slot1 + 1 <= slot7_1)
		end
	end)
	slot0.nameTFStarUIList:align(slot6)
end

slot0_0.updateChar = function(slot0)
end

slot0_0.recycleChar = function(slot0)
	if slot0.shipPrefab and slot0.shipModel then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.shipPrefab, slot0.shipModel)

		slot0.shipPrefab = nil
		slot0.shipModel = nil
	end
end

slot0_0.updateSkillListPanel = function(slot0_1)
	local slot2, slot3_1
	slot2 = slot0_1.curMetaCharacterVO
	slot3_1 = slot0_1:getSkillIDListForShow(slot0_1.curShipVO.configId)

	slot0_1.skillUIItemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			if slot3 then
				slot0_1.skillBtnList[slot3] = slot2

				slot0_1:updateSkillTF(slot2, slot3)
			end
		end
	end)
	slot0_1.skillUIItemList:align(#slot3_1)
end

slot0_0.updateSkillTF = function(slot0_1, slot1, slot2_1)
	local slot4, slot6, slot7, slot9, slot10, slot11, slot12, slot8_1
	slot4 = slot0_1.curMetaCharacterVO
	slot6 = slot1:Find("Skill/Level")
	slot7 = slot1:Find("Skill/Mask/Name")
	slot8_1 = slot1:Find("Skill/Arrow")
	slot9 = slot1:Find("Lock")
	slot10 = slot1:Find("Learning")
	slot11 = getSkillConfig(slot2_1)
	slot12 = slot0_1.curShipVO:getMetaSkillLevelBySkillID(slot2_1)

	setImageSprite(slot1:Find("Skill/Icon"), LoadSprite("skillicon/" .. slot11.icon))
	setScrollText(slot7, getSkillName(slot11.id))

	if slot12 > 0 then
		setText(slot6, "LEVEL: " .. slot12)
		setActive(slot9, false)
		onButton(slot0_1, slot1, function ()
			if not isActive(slot8_1) then
				eachChild(slot0_1.skillContainer, function (slot0)
					setActive(slot0:Find("Skill/Arrow"), false)
				end)
				setActive(slot8_1, true)
				slot0_1:updateTaskPanel(slot2_1)
			end
		end, SFX_PANEL)
	else
		setText(slot6, "LEVEL: ??")
		setActive(slot9, true)
		onButton(slot0_1, slot1, function ()
			slot0_1:openUnlockSkillPanel(slot2_1)
		end, SFX_PANEL)
	end
end

slot0_0.updateSkillTFLearning = function(slot0)
	local slot8
	slot1 = slot0.curShipVO

	for slot5, slot6 in pairs(slot0.skillBtnList) do
		slot8 = slot1:isSkillLevelMax(slot5)

		setActive(slot6:Find("Learning"), slot5 == slot0.curSkillID and not slot8)
	end
end

slot0_0.TryPlayGuide = function(slot0)
	pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0025")
end

slot0_0.updateExpPanel = function(slot0)
	slot2 = slot0:isAllSkillMaxLevel()

	if slot0:isAllSkillLock() or slot2 then
		setActive(slot0.expPanel, false)
	elseif slot0.curSkillID > 0 then
		setActive(slot0.expPanel, true)
		setText(slot0.expText, slot0.normalExpValue .. "/" .. pg.gameset.meta_skill_exp_max.key_value)
		setActive(slot0.expDoubleTag, slot0.doubleExpValue < pg.gameset.meta_skill_exp_double.key_value)
	else
		setActive(slot0.expPanel, false)
	end
end

slot0_0.updateSkillInfoPanel = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot10
	slot2 = slot0_1.curShipVO
	slot3 = getSkillConfig(slot1_1)

	setImageSprite(slot0_1.curSkillIcon, LoadSprite("skillicon/" .. slot3.icon))
	setScrollText(slot0_1.curSkillNameScrollText, getSkillName(slot3.id))

	slot4 = pg.skill_data_template[slot1_1].max_level
	slot5 = slot2:getMetaSkillLevelBySkillID(slot1_1)
	slot6 = slot4 <= slot5

	setText(slot0_1.curSkillLevelText, slot5)
	setText(slot0_1.nextSkillLevelText, math.min(slot5 + 1, slot4))
	setText(slot0_1.curSkillDescText, getSkillDesc(slot1_1, slot2:getMetaSkillLevelBySkillID(slot1_1)))
	setActive(slot0_1.curSkillQuickBtn, not slot6 and not LOCK_META_SKILL_QUICK)
	onButton(slot0_1, slot0_1.curSkillQuickBtn, function ()
		slot0_1:emit(MetaCharacterTacticsMediator.ON_QUICK, slot0_1.curShipVO.id, slot1_1)
	end, SFX_PANEL)

	slot8 = slot0_1.skillExpTable[slot1_1]
	slot8 = slot8 or 0

	if not slot6 then
		slot10 = slot0_1:getMetaSkillTacticsConfigBySkillID(slot1_1, slot5).need_exp

		setText(slot0_1.curSkillProgressText, slot8 .. "/" .. slot10)
		setSlider(slot0_1.curSkillProgressSlider, 0, slot10, slot8)

		if slot8 < slot10 then
			-- Nothing
		end
	else
		setText(slot0_1.curSkillProgressText, slot8 .. "/Max")
		setSlider(slot0_1.curSkillProgressSlider, 0, 1, 1)
	end
end

slot0_0.updateTaskListPanel = function(slot0_1, slot1_1)
	local slot5_1
	slot5_1 = slot0_1:sortTaskConfig(slot1_1, slot0_1:getMetaSkillTacticsConfigBySkillID(slot1_1, slot0_1.curShipVO:getMetaSkillLevelBySkillID(slot1_1)).skill_levelup_task)

	slot0_1.taskUIItemList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("Desc")
			slot4 = slot2:Find("AddExp")
			slot5 = slot2:Find("Text")
			slot6 = slot5_1[slot1 + 1]
			slot7 = slot6[1]
			slot8 = slot0_1:getTaskInfoBySkillAndTaskID(slot1_1, slot7)
			slot9 = slot8 and slot8.finishCount
			slot9 = slot9 or 0

			setText(slot4, "+" .. slot6[3])

			slot11 = slot6[2]

			if slot11 == 0 then
				setText(slot5, slot9 .. "/∞")
			else
				setText(slot5, slot9 .. "/" .. slot11)
			end

			setText(slot3, pg.task_meta_data_template[slot7].desc)
		end
	end)
	slot0_1.taskUIItemList:align(#slot5_1)
end

slot0_0.updateTaskPanel = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = slot0_1.curShipVO
	slot3 = slot0_1.curMetaCharacterVO

	if slot2_1:isSkillLevelMax(slot1_1) == true then
		setActive(slot0_1.studySkillTip, false)
		setActive(slot0_1.startSkillTip, false)
		setActive(slot0_1.maxSkillTip, true)
		setActive(slot0_1.skillInfoPanel, true)
		setActive(slot0_1.taskTplContainer, false)
		setActive(slot0_1.taskScrollBar, false)
		slot0_1:updateSkillInfoPanel(slot1_1)
	elseif slot1_1 ~= slot0_1.curSkillID then
		setActive(slot0_1.studySkillTip, false)
		setActive(slot0_1.startSkillTip, true)
		setActive(slot0_1.maxSkillTip, false)
		setActive(slot0_1.skillInfoPanel, true)
		setActive(slot0_1.taskTplContainer, true)
		setActive(slot0_1.taskScrollBar, true)
		slot0_1:updateSkillInfoPanel(slot1_1)
		slot0_1:updateTaskListPanel(slot1_1)
		onButton(slot0_1, slot0_1.studySkillBtn, function ()
			local slot0
			if slot0_1.switchCountLeft == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("meta_switch_skill_disable"))
			else
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("meta_switch_skill_box_title", getSkillName(slot1_1)),
					onYes = function ()
						pg.m02:sendNotification(GAME.TACTICS_META_SWITCH_SKILL, {
							shipID = slot2_1.id,
							skillID = slot1_1
						})
					end
				})
			end
		end, SFX_PANEL)
	else
		setActive(slot0_1.studySkillTip, false)
		setActive(slot0_1.startSkillTip, false)
		setActive(slot0_1.maxSkillTip, false)
		setActive(slot0_1.skillInfoPanel, true)
		setActive(slot0_1.taskTplContainer, true)
		setActive(slot0_1.taskScrollBar, true)
		slot0_1:updateSkillInfoPanel(slot1_1)
		slot0_1:updateTaskListPanel(slot1_1)
	end
end

slot0_0.updateMain = function(slot0)
	slot2 = slot0:getSkillIDListForShow(slot0.curShipVO.configId)
	slot3 = true
	slot4 = 0
	slot3, slot4 = slot0:isAllSkillLock()

	setActive(slot0.taskScrollTF, not slot3)

	if slot3 then
		setActive(slot0.expPanel, false)
		setActive(slot0.skillInfoPanel, false)
		setActive(slot0.taskTplContainer, false)
		setActive(slot0.taskScrollBar, false)
		setActive(slot0.studySkillTip, true)
		setActive(slot0.startSkillTip, false)
		setActive(slot0.maxSkillTip, false)
	elseif slot0.curUnlockSkillID then
		triggerButton(slot0.skillBtnList[slot0.curUnlockSkillID])
	elseif slot0.curSkillID > 0 then
		triggerButton(slot0.skillBtnList[slot0.curSkillID])
	else
		triggerButton(slot0.skillBtnList[slot4])
	end
end

slot0_0.tryLearnSkillAfterFirstUnlock = function(slot0)
	slot1 = slot0.curUnlockSkillID

	slot0:switchTacticsSkillData(slot1, 1)
	slot0:updateExpPanel()
	slot0:updateTaskPanel(slot1)
	slot0:updateSkillTFLearning()
	slot0:TryPlayGuide()
end

slot0_0.moveShipImg = function(slot0, slot1)
	local slot3
	slot3 = MetaCharacterConst.UIConfig[slot0.curMetaCharacterVO.id]

	slot0:managedTween(LeanTween.moveX, nil, rtf(slot0.shipImg), slot1 and slot3[7] or -2000, 0.2):setFrom(slot1 and -2000 or slot3[7])
end

slot0_0.moveRightPanel = function(slot0)
	slot1 = 2000
	slot2 = 500

	slot0:managedTween(LeanTween.moveX, nil, rtf(slot0.skillPanel), slot2, 0.2):setFrom(slot1)
	slot0:managedTween(LeanTween.moveX, nil, rtf(slot0.taskPanel), slot2, 0.2):setFrom(slot1)
end

slot0_0.openUnlockSkillPanel = function(slot0_1, slot1)
	local slot2, slot6, slot7_1
	slot2 = slot0_1.curShipVO
	slot0_1.curUnlockSkillID = slot1

	setText(slot0_1.skillUnlockPanelTipText, i18n("meta_unlock_skill_tip", ShipGroup.getDefaultShipNameByGroupID(slot0_1.curMetaCharacterVO.id), getSkillName(slot1)))

	slot6 = slot0_1:getMetaSkillTacticsConfigBySkillID(slot1, 1)
	slot7_1 = slot6.skill_unlock
	slot7_1 = {
		slot6.skill_unlock[1]
	}

	slot0_1.materialUIItemList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot8, slot9, slot10
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot7_1[slot1 + 1]
			slot4 = slot2:Find("Item")
			slot5 = slot2:Find("SelectedTag")
			slot6 = slot2:Find("Count/Text")

			updateDrop(slot4, {
				type = DROP_TYPE_ITEM,
				id = slot3[2],
				count = slot3[3]
			})
			setActive(slot5, false)

			slot8 = slot3[2]
			slot9 = slot3[3]
			slot10 = getProxy(BagProxy):getItemCountById(slot8)

			setText(slot6, (slot10 < slot9 and setColorStr(slot10, COLOR_RED) or setColorStr(slot10, COLOR_GREEN)) .. "/" .. slot9)

			slot0_1.curUnlockMaterialID = slot8
			slot0_1.curUnlockMaterialNeedCount = slot9
		end
	end)
	slot0_1.materialUIItemList:align(#slot7_1)
	setActive(slot0_1.skillUnlockPanel, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.skillUnlockPanel)
end

slot0_0.closeUnlockSkillPanel = function(slot0)
	slot0.curUnlockSkillID = nil
	slot0.curUnlockMaterialID = nil
	slot0.curUnlockMaterialNeedCount = nil

	setActive(slot0.skillUnlockPanel, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.skillUnlockPanel, slot0._tf)
end

slot0_0.enablePartialBlur = function(slot0)
	if slot0._tf then
		slot1 = {}

		table.insert(slot1, slot0.taskPanel)
		table.insert(slot1, slot0.skillPanel)
		slot0:OverlayPanel(slot0._tf, {
			groupDelta = -1,
			pbList = slot1
		})
	end
end

slot0_0.disablePartialBlur = function(slot0)
	if slot0._tf then
		slot0:UnOverlayPanel(slot0._tf)
	end
end

slot0_0.getMetaSkillTacticsConfigBySkillID = function(slot0, slot1, slot2)
	return MetaCharacterConst.getMetaSkillTacticsConfig(slot1, slot2)
end

slot0_0.getTaskInfoBySkillAndTaskID = function(slot0, slot1, slot2)
	slot3 = slot0.taskInfoTable[slot1] or {}

	for slot7, slot8 in ipairs(slot3) do
		if slot8.taskID == slot2 then
			return slot8
		end
	end
end

slot0_0.isAllSkillLock = function(slot0)
	local slot1
	slot1 = slot0.curShipVO
	slot3 = true
	slot4 = 0

	for slot8, slot9 in ipairs(slot0:getSkillIDListForShow(slot1.configId)) do
		if slot1:getMetaSkillLevelBySkillID(slot9) > 0 then
			slot3 = false
			slot4 = slot9

			break
		end
	end

	return slot3, slot4
end

slot0_0.isAllSkillMaxLevel = function(slot0)
	local slot1
	slot1 = slot0.curShipVO
	slot3 = true

	for slot7, slot8 in ipairs(slot0:getSkillIDListForShow(slot1.configId)) do
		if not slot1:isSkillLevelMax(slot8) then
			return false
		end
	end
end

slot0_0.updateTacticsRedTag = function(slot0)
	local slot1, slot10
	slot1 = slot0.curShipVO
	slot2 = slot1:getMetaCharacter()
	slot4 = false

	for slot8, slot9 in ipairs(slot0:getSkillIDListForShow(slot1.configId)) do
		slot10 = slot1:getMetaSkillLevelBySkillID(slot9)
		slot11 = slot1:isSkillLevelMax(slot9)

		if slot10 > 0 and not slot11 and slot0:getMetaSkillTacticsConfigBySkillID(slot9, slot10).need_exp <= (slot0.skillExpTable and slot0.skillExpTable[slot9] or 0) then
			slot4 = true

			break
		end
	end
end

slot0_0.sortTaskConfig = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = Clone(slot2)

	table.sort(slot3, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot10, slot11
		slot2 = slot0[1]
		slot3 = slot1[1]
		slot4 = slot0[2]
		slot5 = slot1[2]
		slot6 = slot0_1:getTaskInfoBySkillAndTaskID(slot1_1, slot2)
		slot7 = slot0_1:getTaskInfoBySkillAndTaskID(slot1_1, slot3)
		slot10 = slot4 > 0 and (slot6 and slot6.finishCount or 0) <= slot4
		slot11 = slot5 > 0 and (slot7 and slot7.finishCount or 0) <= slot5

		if slot4 == 0 and slot5 == 0 then
			return slot2 < slot3
		elseif slot4 == 0 then
			return true
		elseif slot5 == 0 then
			return false
		elseif slot10 == true and slot11 == true then
			return slot2 < slot3
		elseif slot10 == true then
			return false
		elseif slot11 == true then
			return true
		else
			return slot2 < slot3
		end
	end)

	return slot3
end

slot0_0.getSkillIDListForShow = function(slot0, slot1)
	return MetaCharacterConst.getTacticsSkillIDListByShipConfigID(slot1)
end

return slot0_0
