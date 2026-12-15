local slot0, slot1_0
slot0 = class("WorldChapterAutoRewardLayer", BaseUI)

slot0.getUIName = function(slot0)
	return "WorldChapterAutoRewardUI"
end

slot1_0 = 0.1

slot0.init = function(slot0)
	slot0.window = slot0._tf:Find("Window")
	slot0.boxView = slot0.window:Find("Layout/Box/ScrollView")

	setActive(slot0.boxView, true)

	slot0.emptyTip = slot0.window:Find("Layout/Box/EmptyTip")
	slot0.itemList = slot0.boxView:Find("Content/ItemGrid")

	setText(slot0.emptyTip, i18n("autofight_rewards_none"))
	setActive(slot0.emptyTip, false)
	setText(slot0.window:Find("Fixed/top/bg/obtain/title"), i18n("autofight_rewards"))
	setText(slot0.boxView:Find("Content/Title/Text"), i18n("battle_end_subtitle1"))

	slot0.buffTF = slot0.boxView:Find("Content/TextArea")
	slot0.eventTF = slot0.boxView:Find("Content/TextArea_1")
	slot0.proficiencyTF = slot0.boxView:Find("Content/TextArea_2")
end

slot0.didEnter = function(slot0)
	local slot1
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:UpdateView()

	slot1 = getProxy(MetaCharacterProxy):getMetaTacticsInfoOnEnd()

	if slot1 and #slot1 > 0 then
		slot0.metaExpView = MetaExpView.New(slot0.window:Find("Layout"), slot0.event, slot0.contextData)
		slot2 = slot0.metaExpView

		slot2:setData(slot1)
		slot2:Reset()
		slot2:Load()
		slot2:ActionInvoke("Show")
	end
end

slot0.willExit = function(slot0)
	slot0:SkipAnim()

	if slot0.metaExpView then
		slot0.metaExpView:Destroy()
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.UpdateView = function(slot0_1)
	local slot2, slot6, slot8, slot9, slot1_1, slot3_1, slot4_1
	slot1_1 = slot0_1.contextData

	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		if slot0_1.isRewardAnimating then
			slot0_1:SkipAnim()

			return
		end

		existCall(slot1_1.onClose)
		slot0_1:closeView()
	end)
	setText(slot0_1.window:Find("Fixed/ButtonExit/pic"), i18n("autofight_leave"))
	onButton(slot0_1, slot0_1.window:Find("Fixed/ButtonExit"), function ()
		existCall(slot1_1.onClose)
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot2 = {}

	setActive(slot0_1.boxView:Find("Content/Title"), false)
	setActive(slot0_1.itemList, false)
	setActive(slot0_1.buffTF, false)
	setActive(slot0_1.eventTF, false)
	setActive(slot0_1.proficiencyTF, false)

	slot0_1.hasRewards = #slot1_1.awards > 0

	if slot0_1.hasRewards then
		isEmpty = false

		table.insert(slot2, function (slot0)
			setActive(slot0_1.boxView:Find("Content/Title"), true)
			setActive(slot0_1.itemList, true)
			slot0()
		end)

		slot3_1 = CustomIndexLayer.Clone2Full(slot0_1.itemList, #slot1_1.awards)

		for slot7, slot8_1 in ipairs(slot1_1.awards) do
			slot9 = slot3_1[slot7]

			updateDrop(slot9:Find("Shell/Icon"), slot8_1)
			onButton(slot0_1, slot9:Find("Shell/Icon"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot8_1)
			end, SFX_PANEL)
		end

		slot0_1.isRewardAnimating = true
		slot4_1 = {}

		for slot8 = 1, #slot1_1.awards do
			local slot9_1
			slot9_1 = slot3_1[slot8]

			setActive(slot9_1, false)
			table.insert(slot2, function (slot0)
				if slot0_1.exited then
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

	slot0_1.hasBuffMsg = false
	slot3_1 = nowWorld()
	slot4_1 = {}

	for slot8, slot9 in ipairs(slot1_1.buffInfos) do
		if not slot4_1[slot9.id] then
			slot4_1[slot9.id] = slot9.before
		end
	end

	slot6 = underscore.map(pg.gameset.world_mapbuff_list.description, function (slot0)
		if not slot4_1[slot0] then
			return 0
		else
			return slot3_1:GetGlobalBuff(slot0):GetFloor() - slot4_1[slot0]
		end
	end)

	if underscore.any(slot6, function (slot0)
		return slot0 ~= 0
	end) then
		slot0_1.hasBuffMsg = true
		slot0_1.buffMsg = i18n("autofight_effect", unpack(slot6))
	end

	if slot0_1.hasBuffMsg then
		slot8 = slot0_1.buffTF

		setText(slot8:Find("Text"), slot0_1.buffMsg)
		table.insert(slot2, function (slot0)
			setActive(slot0_1.buffTF, true)
			slot0()
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:SkipAnim()
	end)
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
	setActive(slot0.boxView:Find("Content/Title"), slot0.hasRewards)
	setActive(slot0.itemList, slot0.hasRewards)
	setActive(slot0.buffTF, slot0.hasBuffMsg)
	slot0:UpdateEvent()
	setActive(slot0.proficiencyTF, slot0.contextData.proficiency > 0)

	if slot0.contextData.proficiency > 0 then
		setText(slot0.proficiencyTF:Find("Text"), i18n("auto_battle_end_exp", slot0.contextData.proficiency))
	end
end

slot0.UpdateEvent = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ChapterAutoProxy):GetNewEventIds()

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

return slot0
