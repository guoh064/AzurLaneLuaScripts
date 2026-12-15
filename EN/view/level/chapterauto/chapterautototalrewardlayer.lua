local slot0, slot1_0
slot0 = class("ChapterAutoTotalRewardLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ChapterAutoTotalRewardPanel"
end

slot1_0 = 0.15

slot0.init = function(slot0)
	slot0.window = slot0._tf:Find("Window")
	slot0.boxView = slot0.window:Find("Layout/Box/ScrollView")
	slot0.TextTF = slot0.boxView:Find("Content/TextArea2/Text")
	slot0.eventTF = slot0.boxView:Find("Content/TextArea")

	setActive(slot0.eventTF, false)

	slot0.emptyTip = slot0.window:Find("Layout/Box/EmptyTip")

	setText(slot0.emptyTip, i18n("autofight_rewards_none"))
	setText(slot0.window:Find("Fixed/top/bg/obtain/title"), i18n("autofight_rewards"))
	setText(slot0.window:Find("Fixed/top/bg/obtain/title/title_en"), i18n("total_rewards_subtitle"))
	setText(slot0.window:Find("Fixed/ButtonGO/pic"), i18n("text_confirm"))
	setText(slot0.window:Find("Fixed/ButtonExit/pic"), i18n("autofight_leave"))

	slot0.itemList = slot0.boxView:Find("Content/ItemGrid2")
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		if slot0_1.isRewardAnimating then
			slot0_1:SkipAnim()

			return
		end

		existCall(slot0_1.contextData.onClose)
		slot0_1:closeView()
	end)
	onButton(slot0_1, slot0_1.window:Find("Fixed/ButtonGO"), function ()
		existCall(slot0_1.contextData.onClose)
		slot0_1:closeView()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.window:Find("Fixed/ButtonExit"), function ()
		existCall(slot0_1.contextData.onClose)
		slot0_1:closeView()
	end, SFX_CONFIRM)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf, {
		lockGlobalBlur = true
	})
	getProxy(ChapterAutoProxy):SetSkipBatchBuildFlag(false)
	slot0_1:UpdateView()
end

slot0.UpdateView = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot11
	slot1 = {}
	slot2 = slot0_1.contextData.rewards
	slot3 = slot2 and #slot2 > 0
	slot4 = CustomIndexLayer.Clone2Full(slot0_1.itemList, #slot2)

	for slot8, slot9_1 in ipairs(slot4) do
		local slot10_1
		slot10_1 = slot2[slot8]
		slot11 = slot4[slot8]

		updateDrop(slot11:Find("Icon"), slot10_1)
		onButton(slot0_1, slot11:Find("Icon"), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot10_1)
		end, SFX_PANEL)
	end

	if slot3 then
		slot0_1.isRewardAnimating = true

		for slot8 = 1, #slot2 do
			local slot9_1
			slot9_1 = slot4[slot8]

			setActive(slot9_1, false)
			table.insert(slot1, function (slot0)
				if not slot0_1:isLoaded() then
					return
				end

				setActive(slot9_1, true)
				scrollTo(slot0_1.boxView:Find("Content"), {
					y = 0
				})

				slot0_1.LTid = LeanTween.delayedCall(slot1_0, System.Action(slot0)).uniqueId
			end)
		end
	end

	slot5 = {}

	if slot0_1.contextData.isFinished then
		table.insert(slot5, i18n("auto_battle_finish"))
	else
		table.insert(slot5, i18n("auto_battle_stop"))
	end

	table.insert(slot5, i18n("auto_battle_end_exp", slot0_1.contextData.proficiency))
	table.insert(slot5, i18n("auto_battle_end_status", slot0_1.contextData.totalTimes, slot0_1.contextData.finishTimes))

	if #slot5 > 0 then
		setText(slot0_1.TextTF, table.concat(slot5, "\n"))
	end

	slot0_1:ShowShips(slot2)
	seriesAsync(slot1, function ()
		slot0_1:SkipAnim()
		slot0_1:UpdateEvent()
	end)
end

slot0.ShowShips = function(slot0_1, slot1, slot2)
	local slot4, slot5
	slot4 = getProxy(BayProxy)
	slot4 = slot4:getNewShip(true)
	slot5 = {}

	for slot9 = math.max(1, #slot4 - #_.filter(slot1, function (slot0)
		return slot0.type == DROP_TYPE_SHIP
	end) + 1), #slot4 do
		local slot10_1, slot11_1
		slot10_1 = slot9 == #slot4
		slot11_1 = slot4[slot9]

		if PlayerPrefs.GetInt(DISPLAY_SHIP_GET_EFFECT) == 1 or slot11_1.virgin or (pg.gameset.skip_duplicate_characters_rarity.key_value or ShipRarity.Gold) <= slot11_1:getRarity() then
			table.insert(slot5, function (slot0)
				if getProxy(ChapterAutoProxy):GetSkipBatchBuildFlag() then
					slot0()
				else
					slot0_1:emit(ChapterAutoTotalRewardMediator.GET_NEW_SHIP, slot11_1, slot10_1, slot0)
				end
			end)
		end
	end

	seriesAsync(slot5, slot2)
end

slot0.SkipAnim = function(slot0)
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
end

slot0.UpdateEvent = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ChapterAutoProxy):GetNewEventIds()
	slot0.eventTF = slot0.boxView:Find("Content/TextArea")

	setActive(slot0.eventTF, #slot1 > 0)

	if #slot1 <= 0 then
		return
	end

	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		table.insert(slot2, i18n("autofight_entrust", pg.collection_template[slot7] and pg.collection_template[slot7].title or ""))
	end

	setText(slot0.eventTF:Find("Text"), table.concat(slot2, "\n"))
end

slot0.onBackPressed = function(slot0)
	existCall(slot0.contextData.onClose)
	slot0:closeView()
end

slot0.willExit = function(slot0)
	getProxy(ChapterAutoProxy):ClearEventIds()

	slot0.contextData.onClose = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
