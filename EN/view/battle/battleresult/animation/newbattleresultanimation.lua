local slot0, slot1_0
slot0 = class("NewBattleResultAnimation")

slot0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
	slot0.bgImage = slot0._tf:GetComponent(typeof(Image))
	slot0.paintingTr = slot0._tf:Find("painting/painting")
	slot0.mask = slot0._tf:Find("mask")
	slot0.items = {}
	slot0.paintingPosition = Vector2(698, 0)
	slot0.paintingSizeDelta = Vector2(625, 1080)

	slot0:Start()
end

slot0.CollectionItems = function(slot0_1, slot1_1)
	eachChild(slot0_1._tf, function (slot0)
		if slot0 ~= slot0_1.mask then
			table.insert(slot1_1, {
				position = slot0.position,
				tr = slot0
			})
		end
	end)
end

slot0.Start = function(slot0)
	if not slot0.handle then
		slot0.handle = UpdateBeat:CreateListener(slot0.Update, slot0)
	end

	UpdateBeat:AddListener(slot0.handle)
end

slot0.Play = function(slot0_1, slot1_1, slot2_1)
	slot0_1.setUp = true

	setActive(slot0_1.mask, true)
	slot0_1:CollectionItems(slot0_1.items)
	slot0_1:MaskItems()
	parallelAsync({
		function (slot0)
			slot0_1:ZoomMask(slot0)
		end,
		function (slot0)
			if not slot1_1 then
				return slot0()
			end

			slot0_1:ZoomPainting(slot1_1, slot0)
		end
	}, function ()
		slot0_1.setUp = false

		slot0_1:RevertItems()
		setActive(slot0_1.mask, false)
		slot0_1:Clear()
		slot2_1()
	end)
end

slot0.ZoomPainting = function(slot0_1, slot1_1, slot2_1)
	onNextTick(function ()
		local slot0, slot5_2
		if slot0_1.exited then
			return
		end

		slot0 = slot0_1.paintingTr:Find("fitter")
		slot0:GetComponent(typeof(PaintingScaler)).enabled = false
		slot5_2 = slot0:GetChild(0)

		slot0_1:SetPivot(slot5_2, slot1_1.pivot)
		LeanTween.value(slot5_2.gameObject, Vector2(slot5_2.position.x, slot5_2.position.y), slot1_1.position, 0.2):setOnUpdate(System.Action_UnityEngine_Vector2(function (slot0)
			slot5_2.position = Vector3(slot0.x, slot0.y, 0)
			slot5_2.localPosition = Vector3(slot5_2.localPosition.x, slot5_2.localPosition.y, 0)
		end))
		LeanTween.value(slot5_2.gameObject, Vector2(slot5_2.localScale.x, slot5_2.localScale.y), slot1_1.scale, 0.2):setOnUpdate(System.Action_UnityEngine_Vector2(function (slot0)
			slot5_2.localScale = Vector3(slot0.x, slot0.y, 1)
		end)):setOnComplete(System.Action(slot2_1))
	end)
end

slot0.SetPivot = function(slot0, slot1, slot2)
	local slot5
	slot3 = slot1.rect.size
	slot4 = slot1.pivot - slot2
	slot5 = Vector3(slot4.x * slot3.x, slot4.y * slot3.y)
	slot1.pivot = slot2
	slot1.localPosition = slot1.localPosition - slot5
end

slot1_0 = function(slot0, slot1)
	return slot0:InverseTransformPoint(slot1)
end

slot0.RevertItems = function(slot0)
	local slot5, slot6
	for slot4 = #slot0.items, 1, -1 do
		slot5 = slot0.items[slot4]
		slot6 = slot5.tr

		setParent(slot6, slot0._tf, true)

		slot6.localPosition = slot1_0(slot0._tf, slot5.position)
	end
end

slot0.ZoomMask = function(slot0_1, slot1)
	LeanTween.value(slot0_1.mask.gameObject, Vector2(418, 936), Vector2(4180, 2000), 0.4):setOnUpdate(System.Action_UnityEngine_Vector2(function (slot0)
		slot0_1.mask.sizeDelta = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot0.MaskItems = function(slot0)
	for slot4 = #slot0.items, 1, -1 do
		setParent(slot0.items[slot4].tr, slot0.mask, true)
	end
end

slot0.Update = function(slot0)
	if slot0.setUp then
		slot0:SynItemsPosition()
	end
end

slot0.SynItemsPosition = function(slot0)
	for slot4, slot5 in ipairs(slot0.items) do
		slot5.tr.localPosition = slot1_0(slot0.mask, slot5.position)
	end
end

slot0.Clear = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)

		slot0.handle = nil
	end

	if LeanTween.isTweening(slot0.mask.gameObject) then
		LeanTween.cancel(slot0.mask.gameObject)
	end

	if LeanTween.isTweening(slot0.paintingTr.gameObject) then
		LeanTween.cancel(slot0.paintingTr.gameObject)
	end
end

slot0.Dispose = function(slot0)
	slot0.exited = true

	slot0:Clear()
end

return slot0
