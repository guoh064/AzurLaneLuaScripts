local slot0_0, slot1_0
slot0_0 = class("LevelStageTotalRewardPanel", import("view.level.BaseTotalRewardPanel"))

slot0_0.getUIName = function(slot0)
	return "LevelStageTotalRewardPanel"
end

slot1_0 = 0.15

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0.itemList = slot0.boxView:Find("Content/ItemGrid")
	slot0.itemListSub = slot0.boxView:Find("Content/ItemGridSub")
	slot0.spList = slot0.window:Find("Fixed/SpList")

	setText(slot0.boxView:Find("Content/Title/Text"), i18n("battle_end_subtitle1"))
	setText(slot0.boxView:Find("Content/TitleSub/Text"), i18n("settle_rewards_text"))
end

slot0_0.didEnter = function(slot0)
	local slot2, slot3, slot4
	slot0_0.super.didEnter(slot0)

	slot2 = SettingsConst.GetConfigSettingsActivate(SettingsConst.VibrateOnAutoBattle)

	if slot0.contextData.isAutoFight and slot2 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_AUTO_BATTLE)
		LuaHelper.Vibrate()
	end

	slot3 = getProxy(MetaCharacterProxy):getMetaTacticsInfoOnEnd()

	if slot3 and #slot3 > 0 then
		slot0.metaExpView = MetaExpView.New(slot0.window:Find("Layout"), slot0.event, slot0.contextData)
		slot4 = slot0.metaExpView

		slot4:setData(slot3)
		slot4:Reset()
		slot4:Load()
		slot4:ActionInvoke("Show")
	end
end

slot0_0.willExit = function(slot0)
	slot0:SkipAnim()

	if slot0.metaExpView then
		slot0.metaExpView:Destroy()
	end

	slot0_0.super.willExit(slot0)
end

slot0_0.UpdateView = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot21, slot1_1
	slot1_1 = slot0_1.contextData

	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		if slot0_1.isRewardAnimating then
			slot0_1:SkipAnim()

			return
		end

		existCall(slot1_1.onClose)
		slot0_1:closeView()
	end)
	onButton(slot0_1, slot0_1.window:Find("Fixed/ButtonGO"), function ()
		local slot2
		if slot0_1.contextData.spItemID and not (PlayerPrefs.GetInt("autoFight_firstUse_sp", 0) == 1) then
			PlayerPrefs.SetInt("autoFight_firstUse_sp", 1)
			PlayerPrefs.Save()

			slot2 = function()
				slot0_1.contextData.spItemID = nil

				slot0_1:UpdateSPItem()
			end

			slot0_1:HandleShowMsgBox({
				hideNo = true,
				content = i18n("autofight_special_operation_tip"),
				onYes = slot2,
				onNo = slot2
			})

			return
		end

		PlayerPrefs.SetInt(Chapter.GetSPOperationItemCacheKey(slot0_1.contextData.chapter.id), slot0_1.contextData.spItemID or 0)
		slot0_1:emit(LevelMediator2.ON_RETRACKING, slot0_1.contextData.chapter, true)
		slot0_1:closeView()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.window:Find("Fixed/ButtonExit"), function ()
		existCall(slot1_1.onClose)
		slot0_1:closeView()
	end, SFX_CANCEL)
	slot0_1:UpdateSPItem()

	slot2 = slot1_1.rewards
	slot3 = slot1_1.resultRewards
	slot4 = slot1_1.events
	slot5 = slot1_1.guildTasks
	slot6 = slot1_1.guildAutoReceives
	slot8 = slot3 and #slot3 > 0
	slot9 = slot4 and #slot4 > 0
	slot10 = slot5 and table.getCount(slot5) > 0
	slot11 = slot6 and table.getCount(slot6) > 0
	slot12 = true
	slot13 = {}

	setActive(slot0_1.boxView:Find("Content/Title"), false)
	setActive(slot0_1.itemList, false)

	if slot2 and #slot2 > 0 then
		slot12 = false
		slot0_1.hasRewards = true

		table.insert(slot13, function (slot0)
			setActive(slot0_1.boxView:Find("Content/Title"), true)
			setActive(slot0_1.itemList, true)
			slot0()
		end)

		slot14 = CustomIndexLayer.Clone2Full(slot0_1.itemList, #slot2)

		for slot18, slot19_1 in ipairs(slot14) do
			local slot20_1
			slot20_1 = slot2[slot18]
			slot21 = slot14[slot18]

			updateDrop(slot21:Find("Shell/Icon"), slot20_1)
			onButton(slot0_1, slot21:Find("Shell/Icon"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot20_1)
			end, SFX_PANEL)
		end

		slot0_1.isRewardAnimating = true

		for slot18 = 1, #slot2 do
			local slot19_1
			slot19_1 = slot14[slot18]

			setActive(slot19_1, false)
			table.insert(slot13, function (slot0)
				if slot0_1.exited then
					return
				end

				setActive(slot19_1, true)
				scrollTo(slot0_1.boxView:Find("Content"), {
					y = 0
				})

				slot0_1.LTid = LeanTween.delayedCall(slot1_0, System.Action(slot0)).uniqueId
			end)
		end
	end

	setActive(slot0_1.boxView:Find("Content/TitleSub"), false)
	setActive(slot0_1.itemListSub, false)

	if slot8 then
		slot12 = false
		slot0_1.hasResultRewards = true

		table.insert(slot13, function (slot0)
			setActive(slot0_1.boxView:Find("Content/TitleSub"), true)
			setActive(slot0_1.itemListSub, true)
			slot0()
		end)

		slot14 = CustomIndexLayer.Clone2Full(slot0_1.itemListSub, #slot3)

		for slot18, slot19 in ipairs(slot14) do
			local slot20_1_1
			slot20_1_1 = slot3[slot18]
			slot21 = slot14[slot18]

			updateDrop(slot21:Find("Shell/Icon"), slot20_1_1)
			onButton(slot0_1, slot21:Find("Shell/Icon"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot20_1_1)
			end, SFX_PANEL)
		end

		slot0_1.isRewardAnimating = true
		slot15 = {}

		for slot19 = 1, #slot3 do
			local slot20_1_2
			slot20_1_2 = slot14[slot19]

			setActive(slot20_1_2, false)
			table.insert(slot13, function (slot0)
				if slot0_1.exited then
					return
				end

				setActive(slot20_1_2, true)
				scrollTo(slot0_1.boxView:Find("Content"), {
					y = 0
				})

				slot0_1.LTid = LeanTween.delayedCall(slot1_0, System.Action(slot0)).uniqueId
			end)
		end
	end

	setActive(slot0_1.boxView:Find("Content/TextArea"), false)

	slot14 = {}

	if slot9 then
		for slot18, slot19 in ipairs(slot4) do
			table.insert(slot14, i18n("autofight_entrust", pg.collection_template[slot19] and pg.collection_template[slot19].title or ""))
		end
	end

	if slot10 then
		for slot18, slot19 in pairs(slot5) do
			table.insert(slot14, i18n("autofight_task", slot19))
		end
	end

	if slot11 then
		for slot18, slot19 in pairs(slot6) do
			table.insert(slot14, i18n("guild_task_autoaccept_1", slot19))
		end
	end

	if #slot14 > 0 then
		slot12 = false
		slot0_1.hasEventMsg = true
		slot16 = slot0_1.boxView

		setText(slot16:Find("Content/TextArea/Text"), table.concat(slot14, "\n"))
		table.insert(slot13, function (slot0)
			setActive(slot0_1.boxView:Find("Content/TextArea"), true)
			slot0()
		end)
	end

	setActive(slot0_1.boxView, not slot12)
	setActive(slot0_1.emptyTip, slot12)
	seriesAsync(slot13, function ()
		slot0_1:SkipAnim()
	end)
end

slot0_0.UpdateSPItem = function(slot0_1)
	local slot3, slot5, slot8, slot10, slot2_1, slot4_1
	slot2_1 = getProxy(BagProxy):getItemsByType(Item.SPECIAL_OPERATION_TICKET)
	slot3 = noEmptyStr(slot0_1.contextData.chapter:getConfig("special_operation_list")) or {}
	slot4_1 = {}

	for slot8, slot9 in ipairs(pg.benefit_buff_template.get_id_list_by_benefit_type[Chapter.OPERATION_BUFF_TYPE_DESC]) do
		slot10 = pg.benefit_buff_template[slot9]

		if table.contains(slot3, slot9) then
			table.insert(slot4_1, slot10)
		end
	end

	slot5 = 1

	setActive(slot0_1.spList, #slot4_1 ~= 0 and slot0_1.contextData.chapter:GetRestDailyBonus() == 0)

	if #slot4_1 == 0 then
		return
	end

	slot8 = slot0_1.spList

	UIItemList.StaticAlign(slot0_1.spList, slot8:GetChild(0), slot5, function (slot0, slot1, slot2)
		local slot3, slot4, slot6, slot7, slot9, slot5_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot4_1[slot1 + 1]
		slot4 = ActivityBuff.GetBenefitCondition(slot3.benefit_condition)

		assert(slot4[1] == "item")

		slot5_2 = slot4[2]

		setText(slot2:Find("Active/Desc"), slot3.desc)

		slot7 = slot2_1
		slot6 = _.detect(slot7, function (slot0)
			return slot0.configId == slot5_2
		end)
		slot7 = slot6 and slot6.count > 0

		setActive(slot2:Find("Active"), slot7)
		setActive(slot2:Find("Block"), not slot7)

		if not slot7 then
			setText(slot2:Find("Block"):Find("Desc"), i18n("levelScene_select_noitem"))

			return
		end

		setActive(slot2:Find("Active/Item"), true)

		slot9 = slot2:Find("Active/Item/IconTpl")

		updateDrop(slot9, Drop.New({
			id = slot5_2,
			type = DROP_TYPE_ITEM,
			count = slot6 and slot6.count or 0
		}))
		onButton(slot0_1, slot2, function ()
			local slot0, slot1
			slot0 = slot0_1.contextData
			slot1 = not slot0_1.contextData.spItemID and slot5_2
			slot0.spItemID = slot1 or nil

			if slot0_1.contextData.spItemID then
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_select_sp"))
			end

			slot0_1:UpdateSPItem()
		end, SFX_PANEL)
		onButton(slot0_1, slot2:Find("Active/Item/IconTpl"), function ()
			slot0_1:emit(BaseUI.ON_ITEM, slot5_2)
		end)
		setActive(slot2:Find("Active/Checkbox/Mark"), tobool(slot0_1.contextData.spItemID))
	end)
end

slot0_0.SkipAnim = function(slot0)
	if not slot0.isRewardAnimating then
		return
	end

	slot0.isRewardAnimating = nil

	if slot0.LTid then
		LeanTween.cancel(slot0.LTid)

		slot0.LTid = nil
	end

	eachChild(slot0.itemList, function (slot0)
		setActive(slot0, true)
	end)
	eachChild(slot0.itemListSub, function (slot0)
		setActive(slot0, true)
	end)
	setActive(slot0.boxView:Find("Content/Title"), slot0.hasRewards)
	setActive(slot0.itemList, slot0.hasRewards)
	setActive(slot0.boxView:Find("Content/TitleSub"), slot0.hasResultRewards)
	setActive(slot0.itemListSub, slot0.hasResultRewards)
	setActive(slot0.boxView:Find("Content/TextArea"), slot0.hasEventMsg)
end

return slot0_0
