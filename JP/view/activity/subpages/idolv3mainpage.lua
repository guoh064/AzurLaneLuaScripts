local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("IdolV3MainPage", import(".TemplatePage.PreviewTemplatePage"))
slot1_0 = {
	"1",
	"2",
	"3",
	"4",
	"5",
	"6"
}
slot2_0 = 2
slot3_0 = 0.4

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.paintTF = slot0.bg:Find("Image")
end

slot0_0.OnUpdateFlush = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:ShowNextPainting()
	end, slot2_0 + slot3_0, -1)

	slot0_1.timer:Start()
end

slot0_0.ShowNextPainting = function(slot0_1)
	local slot1_1
	if not slot0_1.curIndex then
		slot0_1.curIndex = 1
	end

	slot0_1.curIndex = slot0_1.curIndex + 1

	if slot0_1.curIndex > #slot1_0 then
		slot0_1.curIndex = 1
	end

	slot1_1 = slot1_0[slot0_1.curIndex]

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:managedTween(LeanTween.value, nil, go(slot0_1.paintTF), 1, 0, slot3_0 / 2)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				GetOrAddComponent(slot0_1.paintTF, typeof(CanvasGroup)).alpha = slot0
			end))

			slot1:setOnComplete(System.Action(function ()
				slot0_2()
			end))
		end,
		function (slot0_2)
			GetSpriteFromAtlasAsync("ui/activityuipage/idolv3mainpage_atlas", slot1_1, function (slot0)
				slot0_1.paintTF:GetComponent(typeof(Image)).sprite = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:managedTween(LeanTween.value, nil, go(slot0_1.paintTF), 0, 1, slot3_0 / 2)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				GetOrAddComponent(slot0_1.paintTF, typeof(CanvasGroup)).alpha = slot0
			end))

			slot1:setOnComplete(System.Action(function ()
				slot0_2()
			end))
		end
	})
end

slot0_0.OnHideFlush = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0:cleanManagedTween()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

return slot0_0
