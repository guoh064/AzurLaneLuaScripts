local slot0, slot1_0
slot0 = class("WorldAutoFightRewardLayer", BaseUI)

slot0.getUIName = function(slot0)
	return "WorldAutoFightRewardUI"
end

slot1_0 = 0.1

slot0.init = function(slot0)
	slot0.window = slot0._tf:Find("Window")
	slot0.boxView = slot0.window:Find("Layout/Box/ScrollView")
	slot0.emptyTip = slot0.window:Find("Layout/Box/EmptyTip")
	slot0.itemList = slot0.boxView:Find("Content/ItemGrid")

	setText(slot0.emptyTip, i18n("autofight_rewards_none"))
	setText(slot0.window:Find("Fixed/top/bg/obtain/title"), i18n("autofight_rewards"))
	setText(slot0.boxView:Find("Content/Title/Text"), i18n("battle_end_subtitle1"))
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
	local slot5, slot6, slot8, slot9, slot11, slot14, slot1_1, slot4_1, slot3_1, slot2_1, slot7_1
	slot1_1 = slot0_1.contextData
	slot4_1 = slot0_1._tf

	onButton(slot0_1, slot4_1:Find("BG"), function ()
		if slot0_1.isRewardAnimating then
			slot0_1:SkipAnim()

			return
		end

		existCall(slot1_1.onClose)
		slot0_1:closeView()
	end)

	slot3_1 = slot0_1.window

	setText(slot3_1:Find("Fixed/ButtonExit/pic"), i18n("autofight_leave"))

	slot4_1 = slot0_1.window

	onButton(slot0_1, slot4_1:Find("Fixed/ButtonExit"), function ()
		existCall(slot1_1.onClose)
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot2_1 = nowWorld()
	slot3_1 = slot2_1.autoInfos

	slot2_1:InitAutoInfos()
	DropResultIntegration(slot3_1.drops)

	slot4_1 = underscore.map(slot3_1.drops, function (slot0)
		if slot0.type == DROP_TYPE_WORLD_COLLECTION then
			assert(WorldCollectionProxy.GetCollectionType(slot0.id) == WorldCollectionProxy.WorldCollectionType.FILE, string.format("collection drop type error#%d", slot0.id))
			table.insert(slot3_1.message, i18n("autofight_file", WorldCollectionProxy.GetCollectionTemplate(slot0.id).name))
		else
			return {
				drop = slot0
			}
		end
	end)

	for slot8_1, slot9 in ipairs(slot3_1.salvage) do
		local slot12_1
		DropResultIntegration(slot9)

		slot12_1 = function(slot0)
			table.insert(slot4_1, {
				drop = slot0,
				salvage = slot8_1
			})
		end

		underscore.each(slot9, slot12_1)
	end

	slot5 = true
	slot6 = {}

	setActive(slot0_1.boxView:Find("Content/Title"), false)
	setActive(slot0_1.itemList, false)

	slot0_1.hasRewards = #slot4_1 > 0

	if slot0_1.hasRewards then
		slot5 = false

		table.insert(slot6, function (slot0)
			setActive(slot0_1.boxView:Find("Content/Title"), true)
			setActive(slot0_1.itemList, true)
			slot0()
		end)

		slot7_1 = CustomIndexLayer.Clone2Full(slot0_1.itemList, #slot4_1)

		for slot11, slot12_1 in ipairs(slot4_1) do
			local slot13_1
			slot13_1 = slot12_1.drop
			slot14 = slot7_1[slot11]

			updateDrop(slot14:Find("Shell/Icon"), slot13_1)
			onButton(slot0_1, slot14:Find("Shell/Icon"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot13_1)
			end, SFX_PANEL)
			setActive(slot14:Find("salvage"), slot12_1.salvage)

			if slot12_1.salvage then
				eachChild(slot14:Find("salvage"), function (slot0)
					setActive(slot0, slot0.name == tostring(slot12_1.salvage))
				end)
			end
		end

		slot0_1.isRewardAnimating = true
		slot8 = {}

		for slot12 = 1, #slot4_1 do
			local slot13_1_1
			slot13_1_1 = slot7_1[slot12]

			setActive(slot13_1_1, false)
			table.insert(slot6, function (slot0)
				if slot0_1.exited then
					return
				end

				setActive(slot13_1_1, true)
				scrollTo(slot0_1.boxView:Find("Content"), {
					y = 0
				})

				slot0_1.LTid = LeanTween.delayedCall(slot1_0, System.Action(slot0)).uniqueId
			end)
		end
	end

	setActive(slot0_1.boxView:Find("Content/TextArea"), false)

	slot7_1 = {}

	for slot11, slot12 in ipairs(slot3_1.buffs) do
		if not slot7_1[slot12.id] then
			slot7_1[slot12.id] = slot12.before
		end
	end

	slot9 = underscore.map(pg.gameset.world_mapbuff_list.description, function (slot0)
		if not slot7_1[slot0] then
			return 0
		else
			return slot2_1:GetGlobalBuff(slot0):GetFloor() - slot7_1[slot0]
		end
	end)

	if underscore.any(slot9, function (slot0)
		return slot0 ~= 0
	end) then
		table.insert(slot3_1.message, i18n("autofight_effect", unpack(slot9)))
	end

	slot0_1.hasEventMsg = #slot3_1.message > 0

	if slot0_1.hasEventMsg then
		slot5 = false
		slot11 = slot0_1.boxView

		setText(slot11:Find("Content/TextArea/Text"), table.concat(slot3_1.message, "\n"))
		table.insert(slot6, function (slot0)
			setActive(slot0_1.boxView:Find("Content/TextArea"), true)
			slot0()
		end)
	end

	setActive(slot0_1.boxView, not slot5)
	setActive(slot0_1.emptyTip, slot5)
	seriesAsync(slot6, function ()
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
	setActive(slot0.boxView:Find("Content/TextArea"), slot0.hasEventMsg)
end

return slot0
