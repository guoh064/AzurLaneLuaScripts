slot0 = class("MetaQuickTacticsLayer", import("...base.BaseUI"))

slot0.getUIName = function(slot0)
	return "MetaQuickTacticsUI"
end

slot0.getGroupName = function(slot0)
	return "MetaCharacterScene"
end

slot0.init = function(slot0)
	slot0:initUITextTips()
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
	slot0:overlayPanel(true)
end

slot0.didEnter = function(slot0)
	slot0:initSkillInfoPanel()
	slot0:initUIItemList()
end

slot0.willExit = function(slot0)
	slot0:overlayPanel(false)
end

slot0.onBackPressed = function(slot0)
	slot0:closeView()
end

slot0.initUITextTips = function(slot0)
	setText(slot0._tf:Find("Content/SkillInfo/UseTip"), i18n("metaskill_up"))
end

slot0.initData = function(slot0)
	slot0.metaProxy = getProxy(MetaCharacterProxy)
	slot0.bagProxy = getProxy(BagProxy)
	slot0.bayProxy = getProxy(BayProxy)
	slot0.shipID = slot0.contextData.shipID
	slot0.skillID = slot0.contextData.skillID
	slot0.bookIDList = pg.item_data_statistics.get_id_list_by_type[Item.METALESSON_TYPE]
	slot0.useCountDict = {}
	slot0.maxCountDict = {}
	slot0.useCountTextDict = {}

	slot0:resetUseData()

	slot0.colorDict = {
		[ItemRarity.Blue] = "#70D4FAFF",
		[ItemRarity.Purple] = "#C380FBFF",
		[ItemRarity.Gold] = "#FFCC4DFF"
	}
	slot0.expDict = {}

	for slot4, slot5 in ipairs(slot0.bookIDList) do
		slot0.expDict[slot5] = tonumber(Item.getConfigData(slot5).usage_arg)
	end
end

slot0.initUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.tpl = slot0._tf:Find("TacticsTpl")
	slot1 = slot0._tf:Find("Content")
	slot0.closeBtn = slot1:Find("Title/CloseBtn")
	slot2 = slot1:Find("SkillInfo")
	slot3 = slot2:Find("Skill")
	slot0.skillNameText = slot3:Find("Name")
	slot0.skillLevelText = slot3:Find("LevelNum")
	slot0.skillLevelUpText = slot3:Find("LevelUp")
	slot4 = slot2:Find("Exp")
	slot0.curExpText = slot4:Find("CurExp")
	slot0.addExpText = slot4:Find("AddExp")
	slot0.totalExpText = slot4:Find("TotalExp")
	slot0.progressBar = slot2:Find("Slider")
	slot0.containerTF = slot1:Find("Container")
	slot5 = slot1:Find("Action")
	slot0.clearBtn = slot5:Find("ClearBtn")
	slot0.onestepBtn = slot5:Find("OneStepBtn")
	slot0.confirmBtn = slot5:Find("ConfirmBtn")
end

slot0.addListener = function(slot0_1)
	local slot1
	slot1 = function()
		slot0_1:closeView()
	end

	onButton(slot0_1, slot0_1.bg, slot1, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, slot1, SFX_PANEL)
	onButton(slot0_1, slot0_1.clearBtn, function ()
		slot0_1:resetUseData()
		slot0_1:updateAfterModifyUseCount()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.onestepBtn, function ()
		slot0_1:oneStep()
		slot0_1:updateAfterModifyUseCount()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1, slot2
		slot0 = 0

		for slot4, slot5 in ipairs(slot0_1.bookIDList) do
			slot0 = slot0 + slot0_1.useCountDict[slot5]
		end

		if slot0 <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))
		else
			slot1, slot2 = slot0_1:preCalcExpOverFlow(0, 0)

			if slot1 then
				slot0_1:emit(MetaQuickTacticsMediator.OPEN_OVERFLOW_LAYER, slot0_1.shipID, slot0_1.skillID, slot0_1.useCountDict, slot2)
			else
				slot0_1:emit(MetaQuickTacticsMediator.USE_TACTICS_BOOK, slot0_1.shipID, slot0_1.skillID, slot0_1.useCountDict)
			end
		end
	end, SFX_PANEL)
end

slot0.overlayPanel = function(slot0, slot1)
	if slot1 and slot0._tf then
		slot0:OverlayPanel(slot0._tf)
	elseif slot0._tf then
		slot0:UnOverlayPanel(slot0._tf)
	end
end

slot0.initSkillInfoPanel = function(slot0)
	slot1 = slot0.skillID
	slot3 = slot0.bayProxy:getShipById(slot0.shipID):getMetaSkillLevelBySkillID(slot1)

	setText(slot0.skillNameText, getSkillName(getSkillConfig(slot1).id))
	setText(slot0.skillLevelText, "LEVEL:" .. slot3)
	setText(slot0.skillLevelUpText, "")

	slot7 = slot0.metaProxy:getMetaTacticsInfoByShipID(slot0.shipID):getSkillExp(slot1)
	slot9 = MetaCharacterConst.getMetaSkillTacticsConfig(slot1, slot3).need_exp

	setText(slot0.curExpText, slot7)
	setText(slot0.totalExpText, slot9)
	setText(slot0.addExpText, "[+0]")
	setSlider(slot0.progressBar, 0, slot9, slot7)
end

slot0.initUIItemList = function(slot0_1)
	slot0_1.uiitemList = UIItemList.New(slot0_1.containerTF, slot0_1.tpl)

	slot0_1.uiitemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTpl(slot1 + 1, slot2)
		end
	end)
	slot0_1.uiitemList:align(#slot0_1.bookIDList)
end

slot0.updateUIItemList = function(slot0)
	slot0.uiitemList:align(#slot0.bookIDList)
end

slot0.updateTpl = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot10_1
	slot3 = slot2:Find("IconTpl")
	slot4 = slot2:Find("Name")
	slot5 = slot2:Find("MinusTenBtn")
	slot6 = slot2:Find("AddTenBtn")
	slot7 = slot2:Find("MinusBtn")
	slot8 = slot2:Find("AddBtn")
	slot9 = slot2:Find("TextBG/UseNum")
	slot10_1 = slot0_1.bookIDList[slot1]
	slot11 = slot0_1:getBookItem(slot10_1)

	if slot0_1.bagProxy:getItemCountById(slot10_1) == 0 then
		slot12 = "0"
	end

	updateDrop(slot3, Drop.New({
		id = slot10_1,
		type = DROP_TYPE_ITEM,
		count = slot12
	}))
	setText(slot4, setColorStr(slot11:getConfig("name"), slot0_1.colorDict[slot11:getConfig("rarity")]))

	slot0_1.useCountTextDict[slot10_1] = slot9

	onButton(slot0_1, slot5, function ()
		slot0_1:tryModifyUseCount(slot10_1, -10)
		slot0_1:updateAfterModifyUseCount()
	end, SFX_PANEL)
	onButton(slot0_1, slot6, function ()
		if not slot0_1:isMaxLevel() and not slot0_1:isCanUpMax() then
			slot0_1:tryModifyUseCount(slot10_1, 10)
			slot0_1:updateAfterModifyUseCount()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot7, function ()
		slot0_1:tryModifyUseCount(slot10_1, -1)
		slot0_1:updateAfterModifyUseCount()
	end, SFX_PANEL)
	onButton(slot0_1, slot8, function ()
		if not slot0_1:isMaxLevel() and not slot0_1:isCanUpMax() then
			slot0_1:tryModifyUseCount(slot10_1, 1)
			slot0_1:updateAfterModifyUseCount()
		end
	end, SFX_PANEL)
end

slot0.updateAfterModifyUseCount = function(slot0)
	local slot1, slot2, slot4, slot5, slot7, slot8
	for slot4, slot5 in ipairs(slot0.bookIDList) do
		setText(slot0.useCountTextDict[slot5], slot0.useCountDict[slot5])
	end

	slot1 = slot0.shipID
	slot2 = slot0.skillID
	slot4 = slot0.bayProxy:getShipById(slot1):getMetaSkillLevelBySkillID(slot2)
	slot5 = slot0:calcAwardExp()
	slot7 = slot0:calcLevelWithAwardExp(slot5) - slot4

	if slot7 > 0 then
		setText(slot0.skillLevelUpText, "+" .. slot7)
	else
		setText(slot0.skillLevelUpText, "")
	end

	setText(slot0.addExpText, string.format("[+%d]", slot5))

	slot8 = MetaCharacterConst.getMetaSkillTacticsConfig(slot2, slot4)

	if slot8 then
		slot9 = slot8.need_exp
		slot11 = slot0.metaProxy:getMetaTacticsInfoByShipID(slot1):getSkillExp(slot2)

		setText(slot0.curExpText, slot11)
		setText(slot0.totalExpText, slot9)
		setSlider(slot0.progressBar, 0, slot9, slot11 + slot5)
	end
end

slot0.updateAfterUse = function(slot0)
	setText(slot0.skillLevelText, "LEVEL:" .. slot0.bayProxy:getShipById(slot0.shipID):getMetaSkillLevelBySkillID(slot0.skillID))

	if slot0:isMaxLevel() then
		setText(slot0.curExpText, "MAX")
		setSlider(slot0.progressBar, 0, 1, 1)
	end

	slot0:updateUIItemList()
end

slot0.getBookItem = function(slot0, slot1)
	return slot0.bagProxy:getItemById(slot1) or Drop.New({
		count = 0,
		type = DROP_TYPE_ITEM,
		id = slot1
	})
end

slot0.resetUseData = function(slot0)
	slot0.useCountDict = slot0.useCountDict or {}
	slot0.maxCountDict = slot0.maxCountDict or {}

	for slot4, slot5 in ipairs(slot0.bookIDList) do
		slot0.useCountDict[slot5] = 0
		slot0.maxCountDict[slot5] = slot0.bagProxy:getItemCountById(slot5)
	end
end

slot0.tryModifyUseCount = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot7
	slot3 = slot0.maxCountDict[slot1]
	slot4 = slot0.useCountDict[slot1]

	if slot3 <= 0 then
		return
	end

	if slot2 < 0 then
		slot0.useCountDict[slot1] = math.clamp(slot4 + slot2, 0, slot3)
	else
		slot5 = math.min(slot3, slot2)
		slot6 = slot0.expDict[slot1]
		slot7 = 0

		for slot11 = 0, slot5 do
			if not slot0:preCalcExpOverFlow(slot7 * slot6, 0) then
				slot7 = slot11

				if slot5 <= slot7 or slot3 <= slot4 + slot7 then
					break
				end
			end
		end

		slot0.useCountDict[slot1] = slot4 + slot7
	end
end

slot0.getLevelTotalExp = function(slot0, slot1)
	local slot6
	slot2 = slot0.skillID
	slot3 = slot0.bayProxy:getShipById(slot0.shipID)
	slot4 = pg.skill_data_template[slot2].max_level
	slot6 = 0

	for slot10, slot11 in ipairs(pg.ship_meta_skilltask.get_id_list_by_skill_ID[slot2]) do
		slot12 = pg.ship_meta_skilltask[slot11]
		slot14 = slot12.need_exp

		if slot12.level < slot1 then
			slot6 = slot6 + slot14
		end
	end

	return slot6
end

slot0.getCurLevelExp = function(slot0)
	slot1 = slot0.skillID

	return slot0:getLevelTotalExp(slot0.bayProxy:getShipById(slot0.shipID):getMetaSkillLevelBySkillID(slot1)) + slot0.metaProxy:getMetaTacticsInfoByShipID(slot0.shipID):getSkillExp(slot1)
end

slot0.calcAwardExp = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.bookIDList) do
		slot1 = slot1 + slot0.useCountDict[slot6] * slot0.expDict[slot6]
	end

	return slot1
end

slot0.calcLevelWithAwardExp = function(slot0, slot1)
	local slot3, slot6, slot12
	slot3 = slot0:getCurLevelExp() + slot1
	slot6 = 1

	for slot10, slot11 in ipairs(pg.ship_meta_skilltask.get_id_list_by_skill_ID[slot0.skillID]) do
		slot12 = pg.ship_meta_skilltask[slot11].need_exp

		if slot12 <= slot3 then
			slot3 = slot3 - slot12
			slot6 = slot6 + 1
		else
			break
		end
	end

	return slot6
end

slot0.isCanUpMax = function(slot0)
	return slot0:getLevelTotalExp(pg.skill_data_template[slot0.skillID].max_level) <= slot0:getCurLevelExp() + slot0:calcAwardExp()
end

slot0.preCalcExpOverFlow = function(slot0, slot1, slot2)
	local slot7, slot11
	slot7 = slot0:getLevelTotalExp(pg.skill_data_template[slot0.skillID].max_level) - slot0:getCurLevelExp()
	slot9 = false
	slot10 = nil
	slot11 = slot0:calcAwardExp() + slot1

	if slot7 <= slot11 and slot2 <= slot11 - slot7 then
		slot9 = true
	end

	return slot9, slot10
end

slot0.oneStep = function(slot0)
	local slot1
	if slot0:isMaxLevel() then
		return
	end

	slot0:resetUseData()

	slot1 = {}

	for slot5, slot6 in ipairs(slot0.bookIDList) do
		if slot0:getBookItem(slot6).count > 0 then
			table.insert(slot1, slot6)
		end
	end

	table.sort(slot1, function (slot0, slot1)
		return slot1 < slot0
	end)

	for slot5, slot6 in ipairs(slot1) do
		slot7 = slot0:getBookItem(slot6)
		slot8 = slot0.expDict[slot6]
		slot9 = slot5 + 1 > #slot1 and 0 or slot0.expDict[slot1[slot5 + 1]]

		for slot13 = 1, slot7.count do
			if slot5 < #slot1 and slot0:preCalcExpOverFlow(slot8, slot9) then
				break
			else
				slot0.useCountDict[slot6] = slot0.useCountDict[slot6] + 1

				if slot0:isCanUpMax() then
					return
				end
			end
		end
	end
end

slot0.isMaxLevel = function(slot0)
	return slot0.bayProxy:getShipById(slot0.shipID):isSkillLevelMax(slot0.skillID)
end

return slot0
