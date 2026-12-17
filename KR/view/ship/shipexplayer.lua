local slot0_0
slot0_0 = class("ShipExpLayer", import("..base.BaseUI"))
slot0_0.TypeDefault = 0
slot0_0.TypeClass = 1

slot0_0.getUIName = function(slot0)
	return "ShipExpUI"
end

slot0_0.init = function(slot0)
	slot0._grade = slot0._tf:Find("grade")
	slot0._gradeLabel = slot0._grade:Find("label")
	slot0._levelText = slot0._grade:Find("Text")
	slot0._main = slot0._tf:Find("main")
	slot0._leftPanel = slot0._main:Find("leftPanel")
	slot0._topBar = slot0._leftPanel:Find("topBar")
	slot0._expResult = slot0._leftPanel:Find("expResult")
	slot0._expContainer = slot0._expResult:Find("expContainer")
	slot0._extpl = slot0:getTpl("ShipCardTpl", slot0._expContainer)
	slot0._skipBtn = slot0._tf:Find("skipLayer")

	setActive(slot0._topBar, false)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.tweenTFs = {}
	slot0_1.timerId = {}

	onButton(slot0_1, slot0_1._skipBtn, function ()
		slot0_1:skip()
	end, SFX_CONFIRM)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	slot0_1:display()
end

slot0_0.display = function(slot0_1)
	local slot1, slot2, slot4, slot12, slot14, slot23
	setActive(slot0_1._grade, true)
	setText(slot0_1._levelText, slot0_1.contextData.title)

	if slot0_1.contextData.type == slot0_0.TypeClass then
		setActive(slot0_1._gradeLabel, false)
	else
		setActive(slot0_1._gradeLabel, true)
		LoadImageSpriteAsync("battlescore/" .. (slot0_1.contextData.isCri and "grade_label_task_perfect" or "grade_label_task_complete"), "", slot0_1._gradeLabel, true)
	end

	slot1 = slot0_1.contextData.top

	setActive(slot0_1._topBar, slot1)

	if slot1 then
		setText(slot0_1._topBar:Find("text_1"), slot1.text1)
		setText(slot0_1._topBar:Find("text_2"), slot1.text2)
		setText(slot0_1._topBar:Find("text_3"), slot1.text3)

		slot0_1._topBar:Find("progress"):GetComponent(typeof(Image)).fillAmount = slot1.progress
	end

	slot0_1._expTFs = {}
	slot0_1._skipExp = {}
	slot0_1._maxRightDelay = 0
	slot2 = {}

	for slot6, slot7 in ipairs(slot0_1.contextData.newShips) do
		local slot8_1
		slot8_1 = slot7.id
		slot2[slot8_1] = slot7
	end

	slot4 = 0.5

	for slot8_1, slot9_1 in ipairs(slot0_1.contextData.oldShips) do
		local slot10_1, slot11_1, slot15_1, slot16_1, slot17_1, slot18_1, slot19_1, slot20_1, slot21_1, slot22_1
		slot10_1 = slot2[slot9_1.id]
		slot11_1 = cloneTplTo(slot0_1._extpl, slot0_1._expContainer)
		slot12 = slot11_1.transform.anchoredPosition
		slot14 = findTF(slot11_1, "content")
		slot11_1.transform.anchoredPosition = Vector3(slot12.x + (16.2 + rtf(slot11_1).rect.width) * (slot8_1 - 1), slot12.y, slot12.z)
		slot0_1._expTFs[#slot0_1._expTFs + 1] = slot11_1

		flushShipCard(slot11_1, slot9_1)
		setScrollText(findTF(slot14, "info/name_mask/name"), slot9_1:GetColorName())

		slot15_1 = findTF(slot14, "dockyard/lv/Text")
		slot16_1 = findTF(slot14, "dockyard/lv_bg/levelUpLabel")
		slot17_1 = findTF(slot14, "dockyard/lv_bg/levelup")

		setText(slot15_1, slot9_1.level)

		slot18_1 = findTF(slot14, "exp")
		slot19_1 = findTF(slot18_1, "exp_text")
		slot20_1 = findTF(slot18_1, "exp_progress")
		slot0_1._maxRightDelay = math.max(slot0_1._maxRightDelay, slot10_1.level - slot9_1.level + slot8_1 * 0.5)

		slot21_1 = function()
			local slot0, slot2, slot1_2
			SetActive(slot18_1, true)

			slot0 = slot9_1:getLevelExpConfig().exp
			slot1_2 = slot10_1:getLevelExpConfig().exp
			slot20_1:GetComponent(typeof(Image)).fillAmount = slot9_1.exp / slot0

			if slot9_1.level < slot10_1.level then
				local slot3_2
				slot2 = 0

				for slot6 = slot9_1.level, slot10_1.level - 1 do
					slot2 = slot2 + slot9_1:getLevelExpConfig(slot6).exp
				end

				slot0_1:PlayAnimation(slot11_1, 0, slot2 + slot10_1.exp - slot9_1.exp, 1, 0, function (slot0)
					setText(slot19_1, "+" .. math.ceil(slot0))
				end)

				slot3_2 = function(slot0)
					local slot1_3
					SetActive(slot16_1, true)
					SetActive(slot17_1, true)

					slot1_3 = slot16_1.localPosition

					LeanTween.moveY(rtf(slot16_1), slot1_3.y + 30, 0.5):setOnComplete(System.Action(function ()
						SetActive(slot16_1, false)

						slot16_1.localPosition = slot1_3

						pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BOAT_LEVEL_UP)
					end))
					setText(slot15_1, slot0)
					table.insert(slot0_1.tweenTFs, slot16_1)
				end

				LeanTween.value(go(slot11_1), slot9_1.exp / slot0, 1, 0.5):setOnUpdate(System.Action_float(function (slot0)
					slot20_1:GetComponent(typeof(Image)).fillAmount = slot0
				end)):setOnComplete(System.Action(function ()
					local slot0, slot1
					slot0 = slot9_1.level + 1

					slot3_2(slot0)

					slot0 = slot0 + 1
					slot1 = 0.1

					while slot0 <= slot10_1.level do
						local slot2_3
						slot2_3 = slot0

						LeanTween.value(go(slot11_1), 0, 1, 1):setOnUpdate(System.Action_float(function (slot0)
							slot20_1:GetComponent(typeof(Image)).fillAmount = slot0
						end)):setDelay(slot1):setOnComplete(System.Action(function ()
							slot3_2(slot2_3)
						end))

						slot1 = slot1 + 1
						slot0 = slot0 + 1
					end

					slot0_1.timerId[slot9_1.id] = pg.TimeMgr.GetInstance():AddTimer("delayTimer", slot1, 0, function ()
						if slot10_1.level == pg.ship_level[#pg.ship_level].level then
							slot20_1:GetComponent(typeof(Image)).fillAmount = 1
							slot0_1._skipExp[slot8_1] = false

							return
						end

						slot0_1:PlayAnimation(slot11_1, 0, slot10_1.exp / slot1_2, 0.5, 0, function (slot0)
							slot20_1:GetComponent(typeof(Image)).fillAmount = slot0
							slot0_1._skipExp[slot8_1] = false
						end)
					end)
				end))
				table.insert(slot0_1.tweenTFs, slot11_1)

				return
			end

			setText(slot19_1, "+" .. math.ceil(slot10_1:getExp() - slot9_1:getExp()))

			if slot9_1.level == slot9_1:getMaxLevel() then
				slot20_1:GetComponent(typeof(Image)).fillAmount = 1
				slot0_1._skipExp[slot8_1] = false

				return
			end

			slot0_1:PlayAnimation(slot11_1, slot9_1.exp / slot0, slot10_1.exp / slot0, 1, 0, function (slot0)
				slot20_1:GetComponent(typeof(Image)).fillAmount = slot0
				slot0_1._skipExp[slot8_1] = false
			end)
		end

		slot0_1._skipExp[slot8_1] = function ()
			local slot0
			LeanTween.cancel(go(slot16_1))
			LeanTween.cancel(go(slot11_1))
			SetActive(slot11_1, true)
			SetActive(slot18_1, true)
			setText(slot15_1, slot10_1.level)

			if slot9_1.level == slot9_1:getMaxLevel() then
				setText(slot19_1, "+" .. math.ceil(slot10_1:getExp() - slot9_1:getExp()))

				slot20_1:GetComponent(typeof(Image)).fillAmount = 1
			else
				if slot9_1.level < slot10_1.level then
					slot0 = 0

					for slot4 = slot9_1.level, slot10_1.level - 1 do
						slot0 = slot0 + slot9_1:getLevelExpConfig(slot4).exp
					end

					setText(slot19_1, "+" .. slot0 + slot10_1.exp - slot9_1.exp)
				else
					setText(slot19_1, "+" .. math.ceil(slot10_1.exp - slot9_1.exp))
				end

				slot20_1:GetComponent(typeof(Image)).fillAmount = slot10_1.exp / slot10_1:getLevelExpConfig().exp
			end

			SetActive(slot16_1, false)

			slot11_1:GetComponent("CanvasGroup").alpha = 1
			rtf(slot11_1).anchoredPosition = Vector2(rtf(slot11_1).anchoredPosition.x, 0)
		end

		slot22_1 = slot11_1:GetComponent("CanvasGroup")
		slot23 = slot8_1 * 0.2

		setActive(slot11_1, false)
		LeanTween.moveY(rtf(slot11_1), 0, 0.2):setOnComplete(System.Action(function ()
			setActive(slot11_1, true)
			slot21_1()
		end)):setDelay(slot23)
		table.insert(slot0_1.tweenTFs, slot11_1)
		LeanTween.value(go(slot11_1), 0, 1, 0.2):setOnUpdate(System.Action_float(function (slot0)
			slot22_1.alpha = slot0
		end)):setDelay(slot23)
	end
end

slot0_0.skip = function(slot0)
	if _.any(slot0._skipExp, function (slot0)
		return slot0
	end) then
		for slot4 = 1, #slot0._skipExp do
			if slot0._skipExp[slot4] then
				slot0._skipExp[slot4]()

				slot0._skipExp[slot4] = false
			end
		end
	else
		slot0:emit(BaseUI.ON_CLOSE)
	end
end

slot0_0.PlayAnimation = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6_1)
	local slot7
	slot7 = LeanTween.value(slot1.gameObject, slot2, slot3, slot4)
	slot7 = slot7:setDelay(slot5)

	slot7:setOnUpdate(System.Action_float(function (slot0)
		slot6_1(slot0)
	end))
	table.insert(slot0.tweenTFs, slot1)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.tweenTFs) do
		if LeanTween.isTweening(go(slot5)) then
			LeanTween.cancel(go(slot5))
		end
	end

	slot0.tweenTFs = nil

	for slot4, slot5 in pairs(slot0.timerId) do
		pg.TimeMgr.GetInstance():RemoveTimer(slot5)
	end

	slot0.timerId = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
