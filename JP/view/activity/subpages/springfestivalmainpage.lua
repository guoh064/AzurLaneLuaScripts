local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("SpringFestivalMainPage", import(".TemplatePage.PreviewTemplatePage"))
slot1_0 = {
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	10,
	11,
	12,
	13,
	14,
	15,
	16,
	17,
	18,
	19
}
slot2_0 = 1
slot3_0 = 3.5

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot1 = slot0._tf
	slot0.rtPrint = slot1:Find("AD/print")
	slot0.prints = {
		slot0.rtPrint:Find("front"),
		slot0.rtPrint:Find("back")
	}
end

slot0_0.OnFirstFlush = function(slot0)
	local slot3
	slot0_0.super.OnFirstFlush(slot0)

	slot3 = slot0.btnList

	onButton(slot0, slot3:Find("mountain"), function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SPRING_FESTIVAL_BACKHILL_2023)
	end, SFX_PANEL)

	slot0.printCount = 0

	setImageAlpha(slot0.prints[1], 0)
	setImageAlpha(slot0.prints[2], 0)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	if slot0_1.LT then
		for slot4, slot5 in ipairs(slot0_1.LT) do
			LeanTween.resume(slot5)
		end
	else
		local slot1_1, slot2_1
		slot0_1.tempImg = nil
		slot1_1 = true
		slot2_1 = nil

		slot2_1 = function()
			slot0_1.LT = {}

			parallelAsync({
				function (slot0_3)
					slot0_1.printCount = slot0_1.printCount % #slot1_0 + 1

					LoadSpriteAtlasAsync("clutter/springfestivalmainpage_" .. slot1_0[slot0_1.printCount], nil, function (slot0)
						if IsNil(slot0_1.rtPrint) then
							return
						else
							slot0_1.tempImg = slot0

							slot0_3()
						end
					end)
				end,
				function (slot0)
					table.insert(slot0_1.LT, LeanTween.alpha(slot0_1.prints[1], 0, slot2_0):setOnComplete(System.Action(slot0)):setDelay(slot1_1 and 0 or slot3_0).uniqueId)
				end,
				function (slot0)
					table.insert(slot0_1.LT, LeanTween.alpha(slot0_1.prints[2], 1, slot2_0):setOnComplete(System.Action(slot0)):setDelay(slot1_1 and 0 or slot3_0).uniqueId)
				end
			}, function ()
				local slot2
				slot1_1 = false
				slot2 = slot0_1.prints[1]
				slot0_1.prints[1] = slot0_1.prints[2]
				slot0_1.prints[2] = slot2

				setImageSprite(slot0_1.prints[2], slot0_1.tempImg, true)
				slot2_1()
			end)
		end

		seriesAsync({
			function (slot0_2)
				slot0_1.printCount = slot0_1.printCount % #slot1_0 + 1

				LoadSpriteAtlasAsync("clutter/springfestivalmainpage_" .. slot1_0[slot0_1.printCount], nil, function (slot0)
					if IsNil(slot0_1.rtPrint) then
						return
					else
						setImageSprite(slot0_1.prints[2], slot0, true)
						slot0_2()
					end
				end)
			end
		}, slot2_1)
	end
end

slot0_0.OnHideFlush = function(slot0)
	if slot0.LT then
		for slot4, slot5 in ipairs(slot0.LT) do
			LeanTween.pause(slot5)
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.LT then
		for slot4, slot5 in ipairs(slot0.LT) do
			LeanTween.cancel(slot5)
		end
	end
end

return slot0_0
