local slot0_0
slot0_0 = class("ClueBuffSelectLayer", import("view.base.BaseUI"))
slot0_0.SP_STRA_MIN_RANGE = 201308
slot0_0.SP_STRA_MAX_RANGE = 201320
slot0_0.SP_STRATEGY_ID = 201321
slot0_0.BOOST_ITEM_ID = 65562
slot0_0.PLYAER_PREF_KEY = "ClueBuffSelectedBySingleEnemyID_"

slot0_0.getUIName = function(slot0)
	return "ClueBuffSelectUI"
end

slot0_0.preloadUIList = function(slot0)
	return {
		slot0:getUIName(),
		"BossSingleFleetSelectView"
	}
end

slot0_0.init = function(slot0_1)
	local slot4, slot5
	slot0_1.closeBtn = slot0_1._tf:Find("Top/BackBtn")

	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK_PRESSED)
	end)

	slot4 = function()
		slot0_1:emit(slot0_0.ON_BACK_PRESSED)
	end

	onButton(slot0_1, slot0_1._tf:Find("mask"), slot4)

	slot0_1.buffContainer = slot0_1._tf:Find("Buff/buff_list")
	slot0_1.buffTmp = slot0_1.buffContainer:Find("buff")
	slot0_1.buffTFs = {}
	slot0_1.strategyList = {}
	slot0_1.buffDescList = {}

	for slot4 = 1, 4 do
		slot5 = slot0_1._tf:Find("Buff/buff_desc_list/buff_desc_" .. slot4)

		table.insert(slot0_1.buffDescList, slot5)
		setText(slot5:Find("unselect"), i18n("clue_buff_unselect"))
	end

	slot0_1.stageName = slot0_1._tf:Find("Stage/stage_name_text")
	slot0_1.stageLV = slot0_1._tf:Find("Stage/stage_level_text")

	setText(slot0_1._tf:Find("Stage/text_stage_reserach"), i18n("clue_buff_research"))
	setText(slot0_1._tf:Find("Stage/text_stage_loot"), i18n("clue_buff_stage_loot"))

	slot0_1.awards = slot0_1._tf:Find("Loot/awards")
	slot0_1.awardTpl = slot0_1._tf:Find("Loot/awards/award")
	slot0_1.goBtn = slot0_1._tf:Find("Combat/go_btn")

	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ClueBuffSelectMediator.ON_FLEET_SELECT, slot0_1.singleID)
	end)

	slot0_1.detailView = slot0_1._tf:Find("Detail")
	slot0_1.detailBtn = slot0_1._tf:Find("BuffDetail")

	setActive(slot0_1.detailBtn, false)

	slot0_1.detailList = UIItemList.New(slot0_1.detailView:Find("panel/list"), slot0_1.detailView:Find("panel/list/item"))

	onButton(slot0_1, slot0_1.detailBtn, function ()
		slot0_1:openDetailView()
	end)

	slot0_1.detailClose = slot0_1.detailView:Find("btnBack")

	onButton(slot0_1, slot0_1.detailClose, function ()
		slot0_1:closeDetailView()
	end)
	onButton(slot0_1, slot0_1.detailView:Find("mask"), function ()
		slot0_1:closeDetailView()
	end)

	slot0_1.ticket = slot0_1._tf:Find("Ticket")
	slot0_1.ticketTips = slot0_1._tf:Find("ticketTips")
	slot0_1.ticketCheckBox = slot0_1.ticket:Find("checkbox")
	slot0_1.useTicket = false

	onButton(slot0_1, slot0_1.ticket:Find("bg"), function ()
		slot0_1:UpdateTicket()
	end)
	setText(slot0_1.ticketTips, i18n("clue_buff_ticket_tips"))

	slot0_1.explore = slot0_1._tf:Find("exploreTarget")

	setActive(slot0_1.explore, true)
	BossSingleBattleFleetSelectViewComponent.AttachFleetSelect(slot0_1, ClueBuffSelectMediator)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.didEnter = function(slot0)
	slot0:updateBuffView()
	slot0:UpdateCluePanel()

	slot0.contextData.selectedBuffList = {}

	for slot4, slot5 in ipairs(slot0.preSelectedBuffList) do
		slot0:selectBuff(slot5)
	end

	if slot0.contextData.editFleet then
		slot0:ShowNormalFleet(slot0.singleID)
	end
end

slot0_0.show = function(slot0)
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.hide = function(slot0)
	setActive(slot0._tf, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.openDetailView = function(slot0)
	setActive(slot0.detailView, true)
	slot0:updateDetailView()
end

slot0_0.closeDetailView = function(slot0)
	setActive(slot0.detailView, false)
end

slot0_0.updateBuffView = function(slot0)
	local slot1, slot3, slot9, slot10, slot11
	slot1 = pg.activity_single_enemy[slot0.singleID]

	for slot6, slot7 in ipairs(slot1.strategy_id) do
		if not table.contains(slot0.strategyList, slot7) then
			setActive(slot0.buffTFs[slot7]:Find("selected"), false)
		end
	end

	slot3 = pg.strategy_data_template

	for slot7, slot8 in ipairs(slot0.buffDescList) do
		slot9 = slot8:Find("mask/desc")
		slot10 = slot9:GetComponent("RectTransform")

		if slot1.strategy_num < slot7 then
			slot8:Find("bg"):GetComponent(typeof(CanvasGroup)).alpha = 0.05

			setActive(slot8:Find("lock"), true)
			setActive(slot9, false)
			setActive(slot8:Find("over_deco"), false)
			setActive(slot8:Find("unselect"), false)
		else
			setActive(slot8:Find("lock"), false)

			if slot0.strategyList[slot7] then
				setActive(slot9, true)

				slot11 = slot3[slot0.strategyList[slot7]]
				slot8:Find("bg"):GetComponent(typeof(CanvasGroup)).alpha = 1

				setText(slot9:Find("index"), slot7)
				setText(slot9:Find("name"), slot11.name)
				setText(slot9:Find("desc"), slot11.desc)
				setActive(slot8:Find("lock"), false)
				setActive(slot8:Find("unselect"), false)
				Canvas.ForceUpdateCanvases()
				setActive(slot8:Find("over_deco"), slot10.rect.width > 560)
			else
				setActive(slot9, false)

				slot8:Find("bg"):GetComponent(typeof(CanvasGroup)).alpha = 0.2

				setActive(slot8:Find("unselect"), true)
				setActive(slot8:Find("lock"), false)
				setActive(slot8:Find("over_deco"), false)
			end
		end
	end

	for slot7, slot8 in pairs(slot0.buffTFs) do
		if table.contains(slot0.strategyList, slot7) then
			setActive(slot8:Find("selected"), true)
			setImageSprite(slot8:Find("selected/counter"), LoadSprite("ui/cluebuffselectui_atlas", "buff_n_" .. table.indexof(slot0.strategyList, slot7)), true)
		else
			setActive(slot8:Find("selected"), false)
		end
	end

	setActive(slot0.detailBtn, #slot0.strategyList > 0)

	if slot0.ptAwardTF then
		setActive(slot0.ptAwardTF:Find("boost"), #slot0.strategyList > 0)
		setText(slot0.ptAwardTF:Find("boost/boost"), "+" .. 5 * #slot0.strategyList .. "%")
	end

	PlayerPrefs.SetString(slot0_0.PLYAER_PREF_KEY .. slot0.singleID, table.concat({
		unpack(slot0.strategyList)
	}, "|"))
	setText(slot0._tf:Find("Stage/text_stage_buff_count"), "(" .. #slot0.strategyList .. "/" .. slot1.strategy_num .. ")")
end

slot0_0.UpdateCluePanel = function(slot0)
	local slot3, slot5
	slot3 = PlayerPrefs.GetInt("investigatingGroupId_" .. ActivityConst.Valleyhospital_ACT_ID .. "_" .. getProxy(PlayerProxy):getRawData().id, 0)
	slot4 = true
	slot5 = nil
	slot6 = 0
	slot7 = pg.activity_clue

	if slot3 ~= 0 then
		slot8 = slot7.get_id_list_by_group[slot3]
		slot5 = {
			slot7[slot8[1]],
			slot7[slot8[2]],
			slot7[slot8[3]]
		}
		slot12 = slot5[3].task_id
		slot6 = getProxy(TaskProxy):getTaskVO(tonumber(slot12)):getProgress()

		for slot12 = 1, 3 do
			if not getProxy(TaskProxy):getFinishTaskById(tonumber(slot5[slot12].task_id)) then
				slot4 = false

				break
			end
		end
	end

	if slot4 then
		setText(slot0.explore:Find("target/Text"), i18n("clue_unselect_tip"))
	else
		setText(slot0.explore:Find("target/Text"), slot5[1].unlock_desc .. slot5[1].unlock_num .. "/" .. slot5[2].unlock_num .. "/" .. slot5[3].unlock_num .. i18n("clue_task_tip", slot6))
	end
end

slot0_0.updateDetailView = function(slot0)
	local slot1, slot2_1, slot3_1
	slot1 = pg.activity_single_enemy[slot0.singleID]
	slot2_1 = {}

	for slot6, slot7 in ipairs(slot0.strategyList) do
		table.insert(slot2_1, slot7)
	end

	for slot6, slot7 in ipairs(slot0.strategyList) do
		if slot0_0.SP_STRA_MIN_RANGE <= slot7 and slot7 <= slot0_0.SP_STRA_MAX_RANGE then
			table.insert(slot2_1, slot0_0.SP_STRATEGY_ID)

			break
		end
	end

	slot3_1 = pg.strategy_data_template

	slot0.detailList:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			slot4 = slot3_1[slot2_1[slot1 + 1]]

			GetImageSpriteFromAtlasAsync("strategyicon/" .. slot4.icon, "", slot2:Find("icon"))
			setText(slot2:Find("textBG/name"), slot4.name)
			setText(slot2:Find("textBG/desc"), slot4.desc)
		end
	end)
	slot0.detailList:align(#slot2_1)
end

slot0_0.SetStageID = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot10
	slot0_1.singleID = slot1
	slot2 = pg.activity_single_enemy[slot0_1.singleID]
	slot3 = pg.strategy_data_template

	setText(slot0_1.stageName, slot2.name)
	setText(slot0_1.stageLV, slot2.level)

	slot8 = slot2.strategy_num

	setText(slot0_1._tf:Find("Stage/text_stage_PTBoost"), i18n("clue_buff_pt_boost", slot8))

	for slot8, slot9_1 in ipairs(slot2.strategy_id) do
		slot10 = cloneTplTo(slot0_1.buffTmp, slot0_1.buffContainer)

		setActive(slot10, true)
		GetImageSpriteFromAtlasAsync("strategyicon/" .. slot3[slot9_1].icon, "", slot10:Find("icon"))
		setActive(slot10:Find("selected"), false)
		onButton(slot0_1, slot10, function ()
			slot0_1:onStrategyClick(slot9_1)
		end)

		slot0_1.buffTFs[slot9_1] = slot10
	end

	setImageSprite(slot0_1._tf:Find("Stage/stage_icon"), LoadSprite("ui/cluebuffselectui_atlas", slot2.icon), true)

	if BossSingleVariableEnemyData.TYPE.SP <= slot2.type then
		setActive(slot0_1._tf:Find("Stage/stage_type_icon"), false)
		setActive(slot0_1.ticket, true)
		setActive(slot0_1.ticketTips, true)
		GetImageSpriteFromAtlasAsync(pg.item_virtual_data_statistics[slot2.enter_cost].icon, "", slot0_1.ticket:Find("icon"), true)
		setText(slot0_1.ticket:Find("count"), getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID).data1)
	else
		setActive(slot0_1._tf:Find("Stage/stage_type_icon"), true)
		setActive(slot0_1.ticket, false)
		setActive(slot0_1.ticketTips, false)
		setImageSprite(slot0_1._tf:Find("Stage/stage_type_icon"), LoadSprite("ui/cluebuffselectui_atlas", "tier_" .. slot2.type), true)

		slot0_1.useTicket = false

		setActive(slot0_1.ticketCheckBox, slot0_1.useTicket)

		slot0_1.contextData.useTicket = slot0_1.useTicket
	end

	slot0_1:updateAwards(pg.expedition_data_template[slot2.expedition_id].award_display, slot0_1.awards, slot0_1.awardTpl)
end

slot0_0.UpdateTicket = function(slot0)
	if getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID).data1 <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("clue_buff_empty_ticket"))
	else
		slot0.useTicket = not slot0.useTicket

		setActive(slot0.ticketCheckBox, slot0.useTicket)

		slot0.contextData.useTicket = slot0.useTicket
	end
end

slot0_0.SetPreSelectedBuff = function(slot0, slot1)
	slot0.preSelectedBuffList = {}

	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.preSelectedBuffList, slot6)
	end
end

slot0_0.onStrategyClick = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.strategyList) do
		if slot6 == slot1 then
			table.remove(slot0.strategyList, slot5)
			table.remove(slot0.contextData.selectedBuffList, slot5)
			slot0:updateBuffView()

			return
		end
	end

	slot0:selectBuff(slot1)
end

slot0_0.selectBuff = function(slot0, slot1)
	if pg.activity_single_enemy[slot0.singleID].strategy_num <= #slot0.strategyList then
		pg.TipsMgr.GetInstance():ShowTips(i18n("clue_buff_reach_max"))

		return
	end

	table.insert(slot0.strategyList, slot1)
	table.insert(slot0.contextData.selectedBuffList, slot1)
	slot0:updateBuffView()
end

slot0_0.updateAwards = function(slot0_1, slot1, slot2, slot3)
	local slot8
	for slot7 = 1, #slot1 do
		local slot9_1, slot10_1
		slot8 = cloneTplTo(slot3, slot2)
		slot9_1 = slot1[slot7]
		slot10_1 = {
			type = slot9_1[1],
			id = slot9_1[2],
			count = slot9_1[3]
		}

		if slot9_1[2] == slot0_0.BOOST_ITEM_ID then
			slot0_1.ptAwardTF = slot8
		end

		updateDrop(findTF(slot8, "mask"), slot10_1)
		onButton(slot0_1, slot8, function ()
			local slot0, slot1, slot3
			slot0 = Item.getConfigData(slot9_1[2])
			slot1 = {
				[99.0] = true
			}

			if slot0 and slot1[slot0.type] then
				slot3 = {}

				for slot7, slot8 in ipairs(slot0.display_icon) do
					slot3[#slot3 + 1] = {
						hideName = true,
						type = slot8[1],
						id = slot8[2]
					}
				end

				slot0_1:emit(slot0_0.ON_DROP_LIST, {
					item2Row = true,
					itemList = slot3,
					content = slot0.display
				})
			else
				slot0_1:emit(BaseUI.ON_DROP, slot10_1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.detailView) then
		slot0:closeDetailView()
	else
		slot0:closeView()
	end
end

return slot0_0
