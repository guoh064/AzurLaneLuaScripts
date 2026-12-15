slot0 = class("LevelStageDOAFeverPanel", import("view.base.BaseSubPanel"))
slot0.PAINTING_RANGE = {
	1,
	7
}

slot0.getUIName = function(slot0)
	return "LevelStageDOAFeverPanel"
end

slot0.OnInit = function(slot0)
	slot0.fillImg = slot0._tf:Find("Fill")
	slot0.maxImg = slot0._tf:Find("Max")

	setActive(slot0.maxImg, false)

	slot0.ratioText = slot0._tf:Find("Text")
	slot0.banner = slot0._tf:Find("Banner")

	setActive(slot0.banner, false)

	slot0.fillAnim = slot0.fillImg:Find("Anim")
end

slot0.UpdateView = function(slot0_1, slot1, slot2)
	local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot3_1 = getProxy(ChapterProxy):GetLastDefeatedEnemy(slot1.id)
	slot4_1 = slot1.defeatEnemies
	slot5_1 = pg.gameset.doa_fever_count.key_value
	slot6_1 = slot4_1 / slot5_1
	slot7_1 = slot5_1 <= slot4_1

	seriesAsync({
		function (slot0)
			local slot1_2, slot2_2, slot3_2, slot4_2, slot5_2, slot6_2
			LeanTween.cancel(go(slot0_1.fillImg), true)

			if not slot3_1 or slot5_1 < slot4_1 then
				slot0()

				return
			end

			setActive(slot0_1.maxImg, false)
			setActive(slot0_1.fillImg, true)
			setActive(slot0_1.ratioText, true)
			setActive(slot0_1.fillAnim, true)

			slot1_2 = math.max(slot4_1 - 1, 0)
			slot2_2 = slot0_1.fillImg:GetComponent(typeof(Image))
			slot3_2 = slot0_1.fillImg.rect.height
			slot4_2 = slot3_2
			slot5_2 = slot0_1.fillAnim.rect.height
			slot6_2 = 3.115264797507788

			LeanTween.value(go(slot0_1.fillImg), 0, 1, 1):setOnUpdate(System.Action_float(function (slot0)
				local slot1, slot2
				slot1 = Mathf.Lerp(slot1_2, slot4_1, slot0) / slot5_1
				slot2 = slot1 * slot3_2
				slot0_1.fillAnim.anchoredPosition = Vector2(0, slot2)
				slot0_1.fillAnim.sizeDelta = Vector2(math.sqrt(math.max(slot4_2 * slot4_2 - slot2 * slot2, 0)) * slot6_2, math.min(1.5 - slot0, 1) * slot5_2)
				slot2_2.fillAmount = slot1

				setText(slot0_1.ratioText, string.format("%02d.%d%%", math.floor(slot1 * 100), math.round(slot1 * 1000) % 10))
			end)):setOnComplete(System.Action(slot0))
		end,
		function (slot0_2)
			local slot1, slot4
			setActive(slot0_1.fillImg, not slot7_1)
			setActive(slot0_1.ratioText, not slot7_1)
			setActive(slot0_1.maxImg, slot7_1)
			setActive(slot0_1.fillAnim, false)

			slot0_1.fillImg:GetComponent(typeof(Image)).fillAmount = slot6_1

			setText(slot0_1.ratioText, string.format("%02d.%d%%", math.floor(slot6_1 * 100), math.round(slot6_1 * 1000) % 10))

			if slot3_1 and slot4_1 == slot5_1 then
				local slot2_2
				slot0_1.viewParent:emit(LevelUIConst.FROZEN)
				pg.UIMgr.GetInstance():OverlayPanel(slot0_1.banner)

				slot1 = slot0_1.banner:Find("Main/Painting")
				slot2_2 = slot1:GetComponent(typeof(Image))

				setImageSprite(slot1, LoadSprite("ui/LevelStageDOAFeverPanel_atlas", tostring(math.random(slot0_1.PAINTING_RANGE[1], slot0_1.PAINTING_RANGE[2]))), true)
				setActive(slot0_1.banner, true)

				slot2_2.enabled = true

				slot4 = function()
					slot2_2.enabled = false
					slot2_2.sprite = nil

					pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.banner, slot0_1._tf)
					setActive(slot0_1.banner, false)
					slot0_1.viewParent:emit(LevelUIConst.UN_FROZEN)
					slot0_2()
				end

				slot0_1.banner:GetComponent(typeof(DftAniEvent)):SetEndEvent(slot4)
				onButton(slot0_1, slot0_1.banner, slot4)

				return
			end

			slot0_2()
		end,
		slot2
	})
end

return slot0
