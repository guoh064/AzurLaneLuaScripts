local slot0_0
slot0_0 = class("LevelContinuousOperationTotalRewardPanel", import("view.level.LevelStageTotalRewardPanel"))

slot0_0.getUIName = function(slot0)
	return "LevelContinuousOperationTotalRewardPanel"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)

	if PlayerPrefs.GetInt(AUTO_BATTLE_LABEL, 0) > 0 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_AUTO_BATTLE)
		LuaHelper.Vibrate()
	end
end

slot0_0.UpdateView = function(slot0_1)
	local slot1, slot2, slot6, slot7, slot8, slot4_1, slot5_1
	slot0_0.super.UpdateView(slot0_1)
	setActive(slot0_1.boxView, true)
	setActive(slot0_1.emptyTip, false)

	slot1 = slot0_1.contextData.continuousData
	slot2 = slot1:GetTotalBattleTime()
	slot4_1 = math.min(slot2, slot0_1.contextData.chapter:GetMaxBattleCount())
	slot5_1 = slot4_1 > 0 and slot1:IsActive()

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

		if slot5_1 then
			getProxy(ChapterProxy):InitContinuousTime(SYSTEM_SCENARIO, slot4_1)
		end

		slot0_1:emit(LevelMediator2.ON_RETRACKING, slot0_1.contextData.chapter, true)
		slot0_1:closeView()
	end, SFX_CONFIRM)

	slot6 = {}
	slot7 = slot1:IsActive()

	if slot7 then
		table.insert(slot6, i18n("multiple_sorties_finish"))
	else
		table.insert(slot6, i18n("multiple_sorties_stop"))
	end

	setActive(slot0_1.boxView:Find("Content/TextArea2/Title/Sucess"), slot7)
	setActive(slot0_1.boxView:Find("Content/TextArea2/Title/Failure"), not slot7)
	table.insert(slot6, i18n("multiple_sorties_main_end", slot2, slot2 - slot1:GetRestBattleTime()))

	if #slot6 > 0 then
		setText(slot0_1.boxView:Find("Content/TextArea2/Title/Text"), slot6[1])
		setText(slot0_1.boxView:Find("Content/TextArea2/Detail"), slot6[2])
	end

	if slot5_1 then
		slot8 = slot0_1.contextData.chapter:GetRestDailyBonus()

		setActive(slot0_1.spList, go(slot0_1.spList).activeSelf and slot8 < slot4_1)
	end

	setActive(slot0_1.window:Find("RetryTimes"), slot5_1)
	setText(slot0_1.window:Find("RetryTimes/Text"), i18n("multiple_sorties_retry_desc", slot4_1))
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
end

return slot0_0
