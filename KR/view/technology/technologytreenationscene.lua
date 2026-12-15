local slot0_0
slot0_0 = class("TechnologyTreeNationScene", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "TechnologyTreeCampUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
end

slot0_0.didEnter = function(slot0)
	slot0:addListener()
	slot0:updateTecItemList()
	slot0:updateOneStepBtn()
	slot0.nationProxy:setRedPointIgnoreTecCampUpgrade()
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.timerList) do
		slot5:Stop()
	end

	slot0.nationProxy:refreshRedPoint()
end

slot0_0.initData = function(slot0)
	slot0.nationProxy = getProxy(TechnologyNationProxy)
	slot0.nationToPoint = slot0.nationProxy:getNationPointList()
	slot0.tecList = slot0.nationProxy:GetTecList()
	slot0.panelList = {}
	slot0.timerList = {}
end

slot0_0.calculateCurBuff = function(slot0, slot1, slot2)
	local slot5, slot6, slot7, slot8, slot12, slot13, slot19, slot20
	slot3 = nil

	if slot1 == 0 then
		return {}, {}, {}
	else
		slot3 = pg.fleet_tech_group[slot2].techs[slot1]
	end

	slot5 = {}
	slot6 = {}

	for slot10, slot11 in ipairs(pg.fleet_tech_template[slot3].add) do
		slot12 = slot11[2]
		slot13 = slot11[3]

		for slot18, slot19 in ipairs(slot11[1]) do
			if slot5[slot19] then
				table.insert(slot5[slot19], {
					attr = slot12,
					value = slot13
				})
			else
				slot5[slot19] = {
					{
						attr = slot12,
						value = slot13
					}
				}
				slot6[#slot6 + 1] = slot19
			end
		end
	end

	slot7 = {}
	slot8 = {}

	for slot12, slot13 in pairs(slot5) do
		if not slot7[slot12] then
			slot7[slot12] = {}
			slot8[slot12] = {}
		end

		for slot17, slot18 in ipairs(slot13) do
			slot19 = slot18.attr
			slot20 = slot18.value

			if not slot7[slot12][slot19] then
				slot7[slot12][slot19] = slot20
				slot8[slot12][#slot8[slot12] + 1] = slot19
			else
				slot7[slot12][slot19] = slot7[slot12][slot19] + slot20
			end
		end
	end

	table.sort(slot6, function (slot0, slot1)
		return slot0 < slot1
	end)

	for slot12, slot13 in pairs(slot8) do
		table.sort(slot13, function (slot0, slot1)
			return slot0 < slot1
		end)
	end

	return slot6, slot8, slot7
end

slot0_0.findUI = function(slot0)
	slot0.scrollRect = slot0._tf:Find("Scroll View")
	slot0.tecItemContainer = slot0._tf:Find("Scroll View/Viewport/Content")
	slot0.scrollRectCom = GetComponent(slot0.scrollRect, "ScrollRect")
	slot0.tecItemTpl = slot0._tf:Find("CampTecItem")
	slot0.typeItemTpl = slot0._tf:Find("TypeItem")
	slot0.buffItemTpl = slot0._tf:Find("BuffItem")
	slot0.tecItemTplOriginWidth = slot0.tecItemTpl.rect.width
	slot0.oneStepBtn = slot0._tf:Find("OneStepBtn")

	if not LOCK_TEC_NATION_AWARD then
		slot0.awardTpl = slot0._tf:Find("IconTpl").gameObject

		setActive(slot0.awardTpl, false)

		slot1 = slot0.awardTpl:AddComponent(typeof(LayoutElement))
		slot1.preferredWidth = 204
		slot1.preferredHeight = 206

		setText(slot0._tf:Find("CampTecItem/AwardPanel/FinishBtn/Text"), i18n("tec_nation_award_finish"))
	else
		setActive(slot0.oneStepBtn, false)
	end
end

slot0_0.onBackPressed = function(slot0)
	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.closeMyself = function(slot0)
	slot0:emit(slot0_0.ON_CLOSE)
end

slot0_0.addListener = function(slot0)
	onButton(slot0, slot0.oneStepBtn, function ()
		pg.m02:sendNotification(GAME.GET_CAMP_TEC_AWARD_ONESTEP)
	end, SFX_PANEL)
end

slot0_0.updateTecItemList = function(slot0_1)
	local slot1
	slot1 = UIItemList.New(slot0_1.tecItemContainer, slot0_1.tecItemTpl)

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot0_1.panelList[slot3] = slot2

			slot0_1:updateTecItem(slot3)
		end
	end)
	slot1:align(#pg.fleet_tech_group.all)
	slot0_1:updateAllTecItemRp()
end

slot0_0.updateAllTecItemRp = function(slot0)
	local slot12
	slot1 = not getProxy(TechnologyNationProxy):getAnyTecCampStudying()

	for slot5, slot6 in pairs(slot0.panelList) do
		slot12, slot13 = nil
		slot12 = not slot0.tecList[slot5] and 0 or table.indexof(pg.fleet_tech_group[slot5].techs, slot0.tecList[slot5].completeID, 1) or 0
		slot15 = nil

		setActive(slot6:Find("BaseInfo"):Find("UpLevelBG"):Find("UpLevelBtn"):Find("RedPoint"), ((slot12 ~= 0 or pg.fleet_tech_template[pg.fleet_tech_group[slot5].techs[1]].pt) and (slot12 ~= #pg.fleet_tech_group[slot5].techs or pg.fleet_tech_template[pg.fleet_tech_group[slot5].techs[slot12]].pt) and pg.fleet_tech_template[pg.fleet_tech_group[slot5].techs[slot12 + 1]].pt) <= slot0.nationToPoint[pg.fleet_tech_group[slot5].nation[1]] and not (slot12 == #pg.fleet_tech_group[slot5].techs) and slot1)
	end
end

slot0_0.updateTecItem = function(slot0_1, slot1_1)
	local slot4, slot5, slot9, slot12, slot15, slot16, slot17, slot18, slot19, slot21, slot22, slot24, slot25, slot26, slot2_1, slot6_1, slot8_1, slot10_1, slot11_1, slot13_1, slot14_1, slot23_1, slot27_1_1, slot28_1, slot29_1
	slot2_1 = slot0_1.panelList[slot1_1]

	slot0_1:updateTecLevelAward(slot2_1:Find("AwardPanel"), slot1_1)

	slot4 = slot2_1:Find("BaseInfo")
	slot5 = slot4:Find("BG/Title/Text")
	slot6_1 = slot4:Find("BG/UpLevelColor")
	slot8_1 = slot4:Find("Code")
	slot9 = slot8_1:Find("NationTextImg")
	slot10_1 = slot4:Find("UpLevelBG")
	slot11_1 = slot10_1:Find("UpLevelBtn")
	slot12 = slot10_1:Find("FinishBtn")
	slot13_1 = slot4:Find("Uping")
	slot14_1 = slot13_1:Find("Text")
	slot15 = slot4:Find("EnglishTextImg")
	slot16 = slot4:Find("ProgressBarBG/Progress")
	slot17 = slot4:Find("CampLogo")
	slot18 = slot4:Find("LevelText/Text")
	slot19 = slot4:Find("PointTextBar")
	slot21 = pg.fleet_tech_group[slot1_1].nation[1]

	setImageSprite(slot4:Find("NationBG"), GetSpriteFromAtlas("TecNation", "camptec_nation_bar_" .. slot21))
	setImageSprite(slot9, GetSpriteFromAtlas("TecNation", "camptec_nation_text_" .. slot21), true)
	setImageSprite(slot15, GetSpriteFromAtlas("TecNation", "camp_tec_english_" .. slot21), true)
	setImageSprite(slot17, GetSpriteFromAtlas("TecNation", "camptec_logo_" .. slot21))
	setText(slot5, pg.fleet_tech_group[slot1_1].name)

	slot22, slot23_1 = nil
	slot22 = not slot0_1.tecList[slot1_1] and 0 or table.indexof(pg.fleet_tech_group[slot1_1].techs, slot0_1.tecList[slot1_1].completeID, 1) or 0
	slot24 = slot0_1.nationToPoint[slot21]
	slot25 = nil

	if slot22 == 0 then
		slot23_1 = pg.fleet_tech_group[slot1_1].techs[1]
		slot25 = pg.fleet_tech_template[slot23_1].pt
	elseif slot22 == #pg.fleet_tech_group[slot1_1].techs then
		slot23_1 = pg.fleet_tech_group[slot1_1].techs[slot22]
		slot25 = pg.fleet_tech_template[slot23_1].pt
	else
		slot23_1 = pg.fleet_tech_group[slot1_1].techs[slot22 + 1]
		slot25 = pg.fleet_tech_template[slot23_1].pt
	end

	slot26 = BaseUI

	slot26:setImageAmount(slot16, 0.1 + 0.8 * slot24 / slot25)
	setText(slot18, slot22)
	setText(slot19, slot24 .. "/" .. slot25)

	slot26 = function(slot0, slot1, slot2)
		setActive(slot8_1, slot0)
		setActive(slot10_1, slot1)
		setActive(slot6_1, slot1)
		setActive(slot11_1, slot1)
		setActive(slot13_1, slot2)
	end

	if not slot0_1.tecList[slot1_1] then
		if slot25 <= slot24 then
			slot26(false, true, false)
		else
			slot26(true, false, false)
		end
	elseif slot22 == #pg.fleet_tech_group[slot1_1].techs then
		slot26(true, false, false)
	elseif slot0_1.tecList[slot1_1].studyID ~= 0 then
		local slot27_1
		slot26(false, false, true)

		if slot0_1.timerList[slot1_1] then
			slot0_1.timerList[slot1_1]:Stop()
		end

		slot27_1 = slot0_1.nationProxy:getLeftTime()

		setText(slot14_1, pg.TimeMgr.GetInstance():DescCDTime(slot27_1))

		slot0_1.timerList[slot1_1] = Timer.New(function ()
			slot27_1 = slot27_1 - 1

			setText(slot14_1, pg.TimeMgr.GetInstance():DescCDTime(slot27_1))

			if slot27_1 == 0 then
				slot0_1.timerList[slot1_1]:Stop()
			end
		end, 1, -1)

		slot0_1.timerList[slot1_1]:Start()
	elseif slot25 <= slot24 then
		slot26(false, true, false)
	else
		slot26(true, false, false)
	end

	onButton(slot0_1, slot11_1, function ()
		slot0_1:emit(TechnologyConst.CLICK_UP_TEC_BTN, slot1_1, slot23_1)
	end, SFX_PANEL)

	slot27_1_1 = slot2_1:Find("Mask/DetailPanel")
	slot28_1 = GetComponent(slot2_1, "LayoutElement")
	slot29_1 = slot27_1_1:Find("Toggle")

	slot0_1:updateDetailPanel(slot27_1_1, slot22, slot1_1, slot21, false)
	onToggle(slot0_1, slot4:Find("BG"), function (slot0)
		local slot1, slot2
		if slot0 then
			triggerToggle(slot29_1, false)

			slot1 = LeanTween.value(go(slot2_1), slot0_1.tecItemTplOriginWidth, slot0_1.tecItemTplOriginWidth + slot27_1_1.rect.width, 0.25)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot28_1.preferredWidth = slot0

				if slot1_1 == #pg.fleet_tech_group.all then
					slot0_1.scrollRectCom.horizontalNormalizedPosition = 1
				end
			end))

			slot1:setOnComplete(System.Action(function ()
				if slot1_1 == #pg.fleet_tech_group.all then
					slot0_1.scrollRectCom.horizontalNormalizedPosition = 1
				end
			end))
		else
			LeanTween.cancel(go(slot2_1))

			slot2 = LeanTween.value(go(slot2_1), slot28_1.preferredWidth, slot0_1.tecItemTplOriginWidth, 0.25)

			slot2:setOnUpdate(System.Action_float(function (slot0)
				slot28_1.preferredWidth = slot0
			end))
		end
	end)
end

slot0_0.updateDetailPanel = function(slot0_1, slot1, slot2_1, slot3_1, slot4, slot5)
	local slot8, slot6_1, slot9_1
	slot6_1 = slot1:Find("TypeItemContainer")

	setImageSprite(slot1:Find("BG/Logo"), GetSpriteFromAtlas("TecNation", "camptec_logo_" .. slot4))

	slot8 = slot1:Find("Toggle")

	if slot2_1 == #pg.fleet_tech_group[slot3_1].techs and slot5 == false then
		setActive(slot8, false)
	end

	slot9_1 = function(slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8, slot17, slot18, slot25, slot10_2, slot11_2
		slot3 = UIItemList.New(slot6_1, slot0_1.typeItemTpl)
		slot4 = nil

		if slot0 == 0 then
			slot3:align(0)

			return
		else
			slot4 = pg.fleet_tech_group[slot1].techs[slot0]
		end

		slot5, slot6, slot7 = nil
		slot8 = Color.New(1, 0.9333333333333333, 0.19215686274509805)

		if slot2 then
			slot5, slot6, slot7 = slot0_1:calculateCurBuff(slot0 - 1, slot1)
		end

		slot10_2 = {}
		slot11_2 = {}

		for slot15, slot16 in ipairs(pg.fleet_tech_template[slot4].add) do
			slot17 = slot16[2]
			slot18 = slot16[3]

			for slot23, slot24 in ipairs(ShipType.FilterOverQuZhuType(slot16[1])) do
				slot25 = nil
				slot25 = (not slot2 or (table.indexof(slot5, slot24, 1) or {
					attr = slot17,
					value = slot18,
					attrColor = slot8,
					valueColor = slot8
				}) and (table.indexof(slot6[slot24], slot17, 1) or {
					attr = slot17,
					value = slot18,
					attrColor = slot8,
					valueColor = slot8
				}) and (slot18 == slot7[slot24][slot17] or {
					attr = slot17,
					value = slot18,
					valueColor = slot8
				}) and {
					attr = slot17,
					value = slot18
				}) and {
					attr = slot17,
					value = slot18
				}

				if slot10_2[slot24] then
					table.insert(slot10_2[slot24], slot25)
				else
					slot10_2[slot24] = {
						slot25
					}
					slot11_2[#slot11_2 + 1] = slot24
				end
			end
		end

		slot3:make(function (slot0, slot1, slot2)
			local slot4, slot5
			if slot0 == UIItemList.EventUpdate then
				slot4 = slot2:Find("BuffItemContainer")
				slot5 = slot11_2[slot1 + 1]

				setImageSprite(slot2:Find("TypeIcon"), GetSpriteFromAtlas("ShipType", "buffitem_tec_" .. slot5))
				slot0_1:upBuffList(slot2, slot10_2[slot5])
			end
		end)
		slot3:align(#slot11_2)
	end

	onToggle(slot0_1, slot8, function (slot0)
		if slot0 == true then
			slot9_1(slot2_1 + 1, slot3_1, true)
		else
			slot9_1(slot2_1, slot3_1)
		end
	end, SFX_PANEL)

	if slot5 == false then
		triggerToggle(slot8, false)
	end
end

slot0_0.upBuffList = function(slot0, slot1, slot2_1)
	local slot4
	slot4 = UIItemList.New(slot1:Find("BuffItemContainer"), slot0.buffItemTpl)

	slot4:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot7, slot8
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("AttrText")
			slot4 = slot2:Find("ValueText")
			slot7 = slot2_1[slot1 + 1].attrColor
			slot8 = slot2_1[slot1 + 1].valueColor

			setText(slot3, AttributeType.Type2Name(pg.attribute_info_by_type[slot2_1[slot1 + 1].attr].name))
			setText(slot4, "+" .. slot2_1[slot1 + 1].value)

			if slot7 then
				setTextColor(slot3, slot7)
			else
				setTextColor(slot3, Color.white)
			end

			if slot8 then
				setTextColor(slot4, slot8)
			else
				setTextColor(slot4, Color.green)
			end
		end
	end)
	slot4:align(#slot2_1)
end

slot0_0.updateTecLevelAward = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot15, slot16, slot17, slot18_1
	if LOCK_TEC_NATION_AWARD then
		setActive(slot1, false)

		return
	end

	slot3 = slot0._tf:Find("AwardItem")
	slot4 = slot1:Find("ItemContainer")
	slot5 = UIItemList.New(slot4, slot0.awardTpl)
	slot6 = slot1:Find("Level")
	slot7 = slot1:Find("Level/Num")
	slot8 = slot1:Find("GetBtn")
	slot9 = slot1:Find("DisGetBtn")
	slot10 = slot1:Find("FinishBtn")
	slot11 = slot0.nationProxy:GetTecItemByGroupID(slot2_1)
	slot12 = pg.fleet_tech_group[slot2_1]
	slot15 = table.indexof(slot12.techs, slot11 and slot11.rewardedID or 0, 1)
	slot15 = slot15 or 0
	slot16 = table.indexof(slot12.techs, slot11 and slot11.completeID or 0, 1)
	slot16 = slot16 or 0
	slot17 = slot15 + 1
	slot18_1 = nil

	if slot15 < slot16 then
		slot18_1 = slot12.techs[slot17]
	elseif slot15 == slot16 and slot15 < #slot12.techs then
		slot18_1 = slot12.techs[slot17]
	end

	if slot18_1 then
		local slot19_1
		setActive(slot6, true)
		setActive(slot4, true)
		setActive(slot8, slot15 < slot16)
		setActive(slot9, slot15 == slot16)
		setActive(slot10, false)
		setText(slot7, slot17)

		slot19_1 = pg.fleet_tech_template[slot18_1].level_award_display

		slot5:make(function (slot0, slot1, slot2)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot19_1[slot1 + 1]

				updateDrop(slot2, {
					type = slot3[1],
					id = slot3[2],
					count = slot3[3]
				})
			end
		end)
		slot5:align(#slot19_1)

		if slot15 < slot16 then
			onButton(slot0, slot8, function ()
				pg.m02:sendNotification(GAME.GET_CAMP_TEC_AWARD, {
					groupID = slot2_1,
					tecID = slot18_1
				})
			end, SFX_PANEL)
		end

		return
	end

	setActive(slot6, false)
	setActive(slot4, false)
	setActive(slot8, false)
	setActive(slot9, false)
	setActive(slot10, true)
end

slot0_0.updateOneStepBtn = function(slot0)
	if LOCK_TEC_NATION_AWARD then
		setActive(slot0.oneStepBtn, false)

		return
	end

	setActive(slot0.oneStepBtn, slot0.nationProxy:isAnyTecCampCanGetAward())
end

slot0_0.updateTecListData = function(slot0)
	slot0.tecList = getProxy(TechnologyNationProxy):GetTecList()
end

return slot0_0
