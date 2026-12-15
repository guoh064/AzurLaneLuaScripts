local slot0_0
slot0_0 = class("LevelStageAutoFightPanel", BaseSubView)

slot0_0.Ctor = function(slot0_1, ...)
	slot0_0.super.Ctor(slot0_1, ...)

	slot0_1.buffer = setmetatable({}, {
		__index = function (slot0, slot1_2)
			return function (slot0, ...)
				slot0_1:ActionInvoke(slot1_2, ...)
			end
		end,
		__newindex = function ()
			errorMsg("Cant write Data in ActionInvoke buffer")
		end
	})
	slot0_1.isFrozen = nil

	slot0_1:bind(LevelUIConst.ON_FROZEN, function ()
		slot0_1.isFrozen = true
	end)
	slot0_1:bind(LevelUIConst.ON_UNFROZEN, function ()
		slot0_1.isFrozen = nil
	end)

	slot0_1.loader = AutoLoader.New()
	slot0_1.isCO = false
end

slot0_0.getUIName = function(slot0)
	return "LevelStageAutoFightPanel"
end

slot0_0.OnInit = function(slot0_1)
	local slot2
	slot0_1.btnOn = slot0_1._tf:Find("On")
	slot0_1.btnOff = slot0_1._tf:Find("Off")

	onButton(slot0_1, slot0_1.btnOn, function ()
		getProxy(ChapterProxy):SetChapterAutoFlag(slot0_1.contextData.chapterVO.id, false, ChapterConst.AUTOFIGHT_STOP_REASON.MANUAL)
		PlayerPrefs.SetInt("chapter_autofight_flag_" .. slot0_1.contextData.chapterVO.id, 0)
		PlayerPrefs.Save()
		slot0_1:UpdateAutoFightMark()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnOff, function ()
		getProxy(ChapterProxy):SetChapterAutoFlag(slot0_1.contextData.chapterVO.id, true)
		PlayerPrefs.SetInt("chapter_autofight_flag_" .. slot0_1.contextData.chapterVO.id, 1)
		PlayerPrefs.Save()
		slot0_1:UpdateAutoFightMark()

		if not slot0_1.isFrozen then
			slot0_1:emit(LevelUIConst.TRIGGER_ACTION)
		end
	end, SFX_PANEL)

	slot0_1.restTime = slot0_1.btnOn:Find("Rest")
	slot2 = string.split(i18n("multiple_sorties_rest_time"), "$1/$2")

	setText(slot0_1.restTime:Find("Text"), slot2[1])
	setText(slot0_1.restTime:Find("Text (2)"), slot2[2])
end

slot0_0.UpdateAutoFightMark = function(slot0)
	local slot1
	slot1 = getProxy(ChapterProxy):GetChapterAutoFlag(slot0.contextData.chapterVO.id) == 1

	setActive(slot0.btnOn, slot1)
	setActive(slot0.btnOff, not slot1)
	slot0:UpdateContinuousOperation()
	slot0:emit(LevelUIConst.STRATEGY_PANEL_AUTOFIGHT_ACTIVE, slot1)
end

slot0_0.UpdateContinuousOperation = function(slot0)
	local slot1, slot3
	slot1 = getProxy(ChapterProxy):GetContinuousData(SYSTEM_SCENARIO)

	if slot1 and slot1:IsActive() then
		slot3 = "$1/$2"
		slot7 = slot1

		for slot7, slot8 in ipairs({
			slot1:GetTotalBattleTime() - slot1:GetRestBattleTime() + 1,
			slot1.GetTotalBattleTime(slot7)
		}) do
			slot3 = string.gsub(slot3, "$" .. slot7, slot8)
		end

		setText(slot0.restTime:Find("Count"), slot3)
		setActive(slot0.restTime, true)

		if not slot0.isCO then
			slot0.loader:GetSprite("ui/levelstageview_atlas", "continuous_operation_on", slot0.btnOn)

			slot0.isCO = true
		end
	else
		setActive(slot0.restTime, false)

		if slot0.isCO then
			slot0.loader:GetSprite("ui/levelstageview_atlas", "continuous_operation_on", slot0.btnOn)

			slot0.isCO = false
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0.loader:Clear()
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
