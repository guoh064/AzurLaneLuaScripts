local slot0_0, slot1_0
slot0_0 = class("ActivityBossTotalRewardPanel", import("view.level.BaseTotalRewardPanel"))

slot0_0.getUIName = function(slot0)
	return "ActivityBossTotalRewardPanel"
end

slot1_0 = 0.15

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0.itemList = slot0.boxView:Find("Content/ItemGrid2")

	setText(slot0.window:Find("Fixed/top/bg/obtain/title"), i18n("autofight_rewards"))
	setText(slot0.window:Find("Fixed/ButtonGO/pic"), i18n("text_confirm"))
end

slot0_0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf, {
		lockGlobalBlur = true
	})
	slot0:UpdateView()

	slot2 = SettingsConst.GetConfigSettingsActivate(SettingsConst.VibrateOnAutoBattle)

	if slot0.contextData.isAutoFight and slot2 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_AUTO_BATTLE)
		LuaHelper.Vibrate()
	end
end

slot0_0.willExit = function(slot0)
	slot0:SkipAnim()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.UpdateView = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot12, slot1_1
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
		existCall(slot1_1.onClose)
		slot0_1:closeView()
	end, SFX_CONFIRM)

	slot2 = slot1_1.rewards
	slot3 = {}
	slot4 = slot2 and #slot2 > 0
	slot5 = CustomIndexLayer.Clone2Full(slot0_1.itemList, #slot2)

	for slot9, slot10_1 in ipairs(slot5) do
		local slot11_1
		slot11_1 = slot2[slot9]
		slot12 = slot5[slot9]

		updateDrop(slot12:Find("Icon"), slot11_1)
		onButton(slot0_1, slot12:Find("Icon"), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot11_1)
		end, SFX_PANEL)
	end

	if slot4 then
		slot0_1.isRewardAnimating = true

		for slot9 = 1, #slot2 do
			local slot10_1
			slot10_1 = slot5[slot9]

			setActive(slot10_1, false)
			table.insert(slot3, function (slot0)
				if slot0_1.exited then
					return
				end

				setActive(slot10_1, true)
				scrollTo(slot0_1.boxView:Find("Content"), {
					y = 0
				})

				slot0_1.LTid = LeanTween.delayedCall(slot1_0, System.Action(slot0)).uniqueId
			end)
		end
	end

	slot6 = {}
	slot7 = slot0_1.contextData.stopReason

	if not slot7 then
		if slot0_1.contextData.isAutoFight then
			table.insert(slot6, i18n("multiple_sorties_finish"))
		else
			table.insert(slot6, i18n("multiple_sorties_stop"))
		end
	else
		table.insert(slot6, slot7 .. i18n("multiple_sorties_stop_tip_end"))
	end

	table.insert(slot6, i18n("multiple_sorties_end_status", slot0_1.contextData.totalBattleTimes, slot0_1.contextData.totalBattleTimes - slot0_1.contextData.continuousBattleTimes))

	if #slot6 > 0 then
		setText(slot0_1.boxView:Find("Content/TextArea2/Text"), table.concat(slot6, "\n"))
	end

	slot0_1:ShowShips(slot2)
	seriesAsync(slot3, function ()
		slot0_1:SkipAnim()
	end)
end

slot0_0.ShowShips = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot12
	slot4 = getProxy(BayProxy)
	slot4 = slot4:getNewShip(true)
	slot5 = {}

	for slot9 = math.max(1, #slot4 - #_.filter(slot1, function (slot0)
		return slot0.type == DROP_TYPE_SHIP
	end) + 1), #slot4 do
		local slot10_1
		slot10_1 = slot4[slot9]
		slot12 = PlayerPrefs.GetInt(DISPLAY_SHIP_GET_EFFECT) == 1 or slot10_1.virgin or (pg.gameset.skip_duplicate_characters_rarity.key_value or ShipRarity.Gold) <= slot10_1:getRarity()

		print(slot12)

		if slot12 then
			table.insert(slot5, function (slot0)
				print("eeeeeeeeeeeee")
				slot0_1:emit(ActivityBossTotalRewardPanelMediator.GET_NEW_SHIP, slot10_1, slot0)
			end)
		end
	end

	seriesAsync(slot5, slot2)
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
end

slot0_0.onBackPressed = function(slot0)
	existCall(slot0.contextData.onClose)
	slot0:closeView()
end

return slot0_0
