local slot0, slot1_0
slot0 = class("NewBattleResultGradePage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "NewBattleResultGradePage"
end

slot0.OnLoaded = function(slot0)
	slot0.parentTr = slot0._tf.parent
	slot0.bgTr = slot0._tf:Find("bg")
	slot0.gradePanel = slot0.bgTr:Find("grade")
	slot0.gradeIcon = slot0.bgTr:Find("grade/icon")
	slot0.gradeTxt = slot0.bgTr:Find("grade/Text")
	slot0.gradeLabel = slot0.bgTr:Find("grade/label")
	slot0.gradeChapterName = slot0.bgTr:Find("grade/chapterName")
	slot0.gradeTxtCG = slot0.gradeTxt:GetComponent(typeof(CanvasGroup))
	slot0.gradeChapterNameCG = slot0.gradeChapterName:GetComponent(typeof(CanvasGroup))
	slot0.objectiveContainer = slot0.bgTr:Find("conditions/list")
	slot0.objectiveTpl = slot0.bgTr:Find("conditions/list/tpl")
	slot0.objectiveContainer.localPosition = Vector3(2000, slot0.objectiveContainer.localPosition.y, 0)

	setText(slot0.bgTr:Find("conditions/Text"), i18n("battle_result_targets"))
end

slot0.SetUp = function(slot0_1, slot1_1)
	slot0_1:Show()
	seriesAsync({
		function (slot0)
			slot0_1:LoadBGAndGrade(slot0)
		end,
		function (slot0)
			slot0_1:PlayEnterAnimation(slot0)
			slot0_1:UpdateChapterName()
		end,
		function (slot0)
			slot0_1:LoadEffects(slot0)
		end,
		function (slot0)
			slot0_1:UpdateObjectives(slot0)
		end,
		function (slot0)
			slot0_1:RegisterEvent(slot0)
		end
	}, function ()
		slot0_1:Clear()
		slot0_1:Destroy()
		slot1_1()
	end)
end

slot0.RegisterEvent = function(slot0, slot1)
	if slot0.exited then
		return
	end

	onButton(slot0, slot0._tf, slot1, SFX_PANEL)

	if slot0.contextData.autoSkipFlag then
		triggerButton(slot0._tf)
	end
end

slot0.Clear = function(slot0)
	removeOnButton(slot0._tf)
end

slot1_0 = function(slot0, slot1)
	local slot3, slot5
	slot2 = slot1.text or ""
	slot3 = slot1.icon
	slot4 = slot1.value or ""
	slot5 = slot0.transform:Find("checkBox"):GetComponent(typeof(Image))

	setActive(slot5.gameObject, slot3)

	if slot3 then
		slot5.sprite = GetSpriteFromAtlas("ui/battleresult_atlas", slot3)

		slot5:SetNativeSize()
	end

	setText(slot0.transform:Find("text"), slot2)
	setText(slot0.transform:Find("value"), slot4)
	setActive(slot0:Find("fx"), true)
end

slot0.GetGetObjectives = function(slot0)
	return NewBattleResultUtil.GetObjectives(slot0.contextData)
end

slot0.UpdateObjectives = function(slot0_1, slot1)
	local slot4, slot5, slot2_1, slot3_1
	slot2_1 = slot0_1:GetGetObjectives()

	if #slot2_1 <= 0 then
		setActive(slot0_1.objectiveTpl, false)
		slot1()

		return
	end

	slot3_1 = {
		slot0_1.objectiveTpl
	}

	for slot7 = 2, #slot2_1 do
		local slot8_1
		slot8_1 = Object.Instantiate(slot0_1.objectiveTpl, slot0_1.objectiveContainer)

		table.insert(slot3_1, slot8_1)
	end

	slot4 = {}

	for slot8_1 = 1, #slot2_1 do
		table.insert(slot4, function (slot0)
			if slot0_1.exited then
				return
			end

			slot1_0(slot3_1[slot8_1], slot2_1[slot8_1])
			onDelayTick(slot0, 0.3)
		end)
	end

	seriesAsync(slot4, slot1)

	slot5 = LeanTween.value(slot0_1.objectiveContainer.gameObject, 2000, 237, 0.3)

	slot5:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.objectiveContainer.localPosition = Vector3(slot0, slot0_1.objectiveContainer.localPosition.y, 0)
	end))
end

slot0.UpdateChapterName = function(slot0)
	setText(slot0.gradeChapterName, NewBattleResultUtil.GetChapterName(slot0.contextData))
end

slot0.LoadEffects = function(slot0_1, slot1_1)
	LoadAnyAsync("BattleResultItems/ResultEffect", "", nil, function (slot0)
		local slot1
		if slot0_1.exited or IsNil(slot0) then
			if slot1_1 then
				slot1_1()
			end

			return
		end

		slot1 = Object.Instantiate(slot0, slot0_1.bgTr)

		setText(slot1.transform:Find("Tips/dianjijixu/bg20"), i18n("battle_result_continue"))

		slot1.name = "ResultEffect"

		slot1.transform:SetSiblingIndex(1)

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.PlayEnterAnimation = function(slot0_1, slot1)
	slot0_1.gradeTxtCG.alpha = 0

	LeanTween.value(slot0_1.gradeTxt.gameObject, 0.2, 1, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.gradeTxtCG.alpha = slot0
	end)):setDelay(0.2)
	LeanTween.value(slot0_1.gradeTxt.gameObject, 1.3, 1, 0.15):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.gradeTxt.localScale = Vector3(slot0, slot0, 1)
	end)):setDelay(0.15)

	slot0_1.gradeLabel.localPosition = slot0_1.gradeLabel.localPosition + Vector3(20, 20)

	LeanTween.moveLocal(slot0_1.gradeLabel.gameObject, slot0_1.gradeLabel.localPosition, 0.15):setDelay(0.15)

	slot0_1.gradeChapterNameCG.alpha = 0

	LeanTween.value(slot0_1.gradeChapterName.gameObject, 0.1, 0.7, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.gradeChapterNameCG.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		slot0_1.gradeChapterNameCG.alpha = 1
	end)):setLoopPingPong(2):setDelay(0.15)
	LeanTween.value(slot0_1.gradeIcon.gameObject, 15, 1, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.gradeIcon.localScale = Vector3(slot0, slot0, 1)
	end)):setOnComplete(System.Action(slot1))
end

slot0.LoadBGAndGrade = function(slot0_1, slot1)
	parallelAsync({
		function (slot0)
			slot0_1:LoadBG(slot0)
		end,
		function (slot0)
			slot0_1:LoadGrade(slot0)
		end
	}, slot1)
end

slot0.LoadBG = function(slot0_1, slot1_1)
	LoadAnyAsync("BattleResultItems/" .. NewBattleResultUtil.Score2Bg(slot0_1.contextData.score), "", nil, function (slot0)
		local slot1
		if slot0_1.exited or IsNil(slot0) then
			if slot1_1 then
				slot1_1()
			end

			return
		end

		slot1 = Object.Instantiate(slot0, slot0_1._parentTf)

		slot1.transform:SetAsFirstSibling()

		slot1.name = "Effect"

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.LoadGrade = function(slot0, slot1)
	slot2, slot3 = NewBattleResultUtil.Score2Grade(slot0.contextData.score, slot0.contextData._scoreMark)

	LoadImageSpriteAsync(slot2, slot0.gradeIcon, true)
	LoadImageSpriteAsync(slot3, slot0.gradeTxt, true)

	if slot1 then
		slot1()
	end
end

slot0.OnDestroy = function(slot0)
	slot0.exited = true

	if slot0:isShowing() then
		slot0:Hide()
	end

	if LeanTween.isTweening(slot0.objectiveContainer.gameObject) then
		LeanTween.cancel(slot0.objectiveContainer.gameObject)
	end

	if LeanTween.isTweening(slot0.gradeTxt.gameObject) then
		LeanTween.cancel(slot0.gradeTxt.gameObject)
	end

	if LeanTween.isTweening(slot0.gradeIcon.gameObject) then
		LeanTween.cancel(slot0.gradeIcon.gameObject)
	end

	if LeanTween.isTweening(slot0.gradeLabel.gameObject) then
		LeanTween.cancel(slot0.gradeLabel.gameObject)
	end

	if LeanTween.isTweening(slot0.gradeChapterNameCG.gameObject) then
		LeanTween.cancel(slot0.gradeChapterNameCG.gameObject)
	end
end

return slot0
