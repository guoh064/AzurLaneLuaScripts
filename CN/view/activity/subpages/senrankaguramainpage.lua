local slot0_0
slot0_0 = class("SenrankaguraMainPage", import(".TemplatePage.PreviewTemplatePage"))
slot0_0.SWITCH_INTERVAL = 6
slot0_0.SWITCH_TIME = 0.5
slot0_0.SWITCH_WIDTH = 367
slot0_0.TACHIE_DELAY = 0.03

slot0_0.OnInit = function(slot0)
	local slot5, slot6
	slot0.bg = slot0._tf:Find("AD/mask")
	slot0.btnList = slot0.bg:Find("btn_list")
	slot0.main = slot0.bg:Find("main")
	slot0.totalNum = slot0.main.childCount
	slot0.randomList = {}
	slot0.children = {}

	for slot4 = 1, slot0.totalNum do
		slot5 = slot0.main:GetChild(slot4 - 1)

		table.insert(slot0.children, slot5)
		setActive(slot5, false)

		if PLATFORM_CODE ~= PLATFORM_CH then
			slot6 = findTF(slot5, "hx")

			if slot6 then
				setActive(slot6, false)
			end
		end
	end
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3, slot4
	slot0_0.super.OnFirstFlush(slot0_1)

	slot3 = slot0_1.btnList

	slot4 = function()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SENRANKAGURA_BACKHILL)
	end

	onButton(slot0_1, slot3:Find("mountain"), slot4, SFX_PANEL)

	for slot4 = 1, slot0_1.totalNum do
		table.insert(slot0_1.randomList, slot4)
	end

	shuffle(slot0_1.randomList)

	slot0_1.index = 1

	setActive(slot0_1.children[slot0_1.randomList[slot0_1.index]], true)

	slot0_1.LTList = {}

	slot0_1.Interval = function()
		table.insert(slot0_1.LTList, LeanTween.delayedCall(go(slot0_1._tf), slot0_0.SWITCH_INTERVAL, System.Action(slot0_1.FadeIn)).uniqueId)
	end

	slot0_1.FadeIn = function()
		local slot0, slot1, slot2_2, slot5_2
		slot0 = slot0_1.children[slot0_1.randomList[slot0_1.index]]
		slot0_1.index = slot0_1.index % slot0_1.totalNum + 1
		slot1 = slot0_1.children[slot0_1.randomList[slot0_1.index]]
		slot2_2 = slot0_0.SWITCH_WIDTH

		setActive(slot1, true)

		slot5_2 = {
			0,
			slot0_0.TACHIE_DELAY,
			slot0_0.TACHIE_DELAY
		}

		table.insert(slot0_1.LTList, LeanTween.delayedCall(go(slot0_1._tf), slot0_0.SWITCH_TIME + slot0_0.TACHIE_DELAY, System.Action(slot0_1.Interval)).uniqueId)
		table.Foreach({
			findTF(slot1, "bg"),
			findTF(slot1, "tachie"),
			findTF(slot1, "hx")
		}, function (slot0, slot1_3)
			local slot3, slot2_3
			setImageAlpha(slot1_3, 0)

			slot2_3 = rtf(slot1_3).anchoredPosition.x

			setAnchoredPosition(slot1_3, {
				x = slot2_2 + slot2_3
			})

			slot3 = function()
				table.insert(slot0_1.LTList, LeanTween.alpha(slot1_3, 1, slot0_0.SWITCH_TIME):setEase(LeanTweenType.easeOutSine).uniqueId)
				table.insert(slot0_1.LTList, LeanTween.moveX(rtf(slot1_3), 0 + slot2_3, slot0_0.SWITCH_TIME):setEase(LeanTweenType.easeOutSine).uniqueId)
			end

			if slot5_2[slot0] > 0 then
				table.insert(slot0_1.LTList, LeanTween.delayedCall(go(slot1_3), slot5_2[slot0], System.Action(slot3)).uniqueId)
			else
				slot3()
			end
		end)
		table.Foreach({
			findTF(slot0, "bg"),
			findTF(slot0, "tachie"),
			findTF(slot0, "hx")
		}, function (slot0, slot1_3)
			local slot4, slot2_3, slot3_3
			slot2_3 = rtf(slot1_3).anchoredPosition.x

			slot3_3 = function()
				setAnchoredPosition(slot1_3, {
					x = slot2_3
				})
			end

			slot4 = function()
				table.insert(slot0_1.LTList, LeanTween.alpha(slot1_3, 0, slot0_0.SWITCH_TIME):setEase(LeanTweenType.easeOutSine).uniqueId)
				table.insert(slot0_1.LTList, LeanTween.moveX(rtf(slot1_3), -slot2_2 + slot2_3, slot0_0.SWITCH_TIME):setOnComplete(System.Action(slot3_3)):setEase(LeanTweenType.easeOutSine).uniqueId)
			end

			if slot5_2[slot0] > 0 then
				table.insert(slot0_1.LTList, LeanTween.delayedCall(go(slot1_3), slot5_2[slot0], System.Action(slot4)).uniqueId)
			else
				slot4()
			end
		end)
	end

	slot0_1.Interval()
end

slot0_0.OnDestroy = function(slot0)
	slot1 = ipairs
	slot2 = slot0.LTList or {}

	for slot4, slot5 in slot1(slot2) do
		LeanTween.cancel(slot5)
	end
end

return slot0_0
