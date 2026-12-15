local slot0_0
slot0_0 = class("AttachmentSpineAnimationCell", import(".StaticCellView"))
slot0_0.SDPosition = Vector2(0, -15)
slot0_0.SDScale = Vector3(0.4, 0.4, 0.4)

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.name = nil
	slot0.model = nil
	slot0.AnimIndex = nil
	slot0.group = {}
	slot0.timer = nil
	slot0.requestDic = {}
end

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityAttachment
end

slot0_0.Set = function(slot0_1, slot1)
	local slot2_1
	if slot0_1.name == slot1 then
		return
	end

	slot0_1:ClearLoader()
	table.clear(slot0_1.group)

	slot0_1.name = slot1

	if IsNil(slot0_1.go) then
		slot0_1:PrepareBase("SD")
		slot0_1:OverrideCanvas()
		slot0_1:ResetCanvasOrder()
	end

	slot2_1 = nil
	slot2_1 = slot0_1:GetLoader():GetSpine(slot1, function (slot0)
		if slot0_1.requestDic.SD then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestDic.SD)

			slot0_1.requestDic.SD = nil
		end

		slot0_1.requestDic.SD = slot2_1
		slot0_1.spineChar = slot0
		slot0_1.model = slot0:GetModel()

		slot0:SetParent(slot0_1.go)
		slot0:SetAnchoredPosition(slot0_1.SDPosition)
		slot0:SetLocalScale(slot0_1.SDScale)
		slot0_1:PlayAction(slot0_1.AnimIndex)
	end)

	slot0_1:GetLoader():RegisterInst(slot0_1.tf, slot2_1)
end

slot0_0.SetRoutine = function(slot0, slot1)
	table.clear(slot0.group)

	slot0.AnimIndex = nil
	slot2 = ipairs
	slot3 = slot1 or {}

	for slot5, slot6 in slot2(slot3) do
		slot0.group[slot5] = slot6
	end

	if #slot0.group < 1 then
		table.insert(slot0.group, {
			action = "default",
			duration = 9999
		})
	end

	slot0:PlayAction(math.min(#slot0.group, 1))
end

slot0_0.PlayAction = function(slot0_1, slot1_1)
	local slot2
	if not slot1_1 or slot1_1 <= 0 or slot1_1 > #slot0_1.group or slot0_1.AnimIndexPlaying == slot1_1 then
		return
	end

	slot0_1.AnimIndex = slot1_1

	if not slot0_1.spineChar then
		return
	end

	slot2 = slot0_1.group[slot1_1]

	slot0_1:ClearTimer()

	slot0_1.timer = Timer.New(function ()
		slot1_1 = slot1_1 + 1

		if slot1_1 > #slot0_1.group then
			slot1_1 = math.min(#slot0_1.group, 1)
		end

		slot0_1:PlayAction(slot1_1)
	end, slot2.duration)

	slot0_1.spineChar:SetAction(slot2.action, 0)
	slot0_1.timer:Start()

	slot0_1.AnimIndexPlaying = slot1_1
end

slot0_0.ClearTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Clear = function(slot0)
	slot0:ClearTimer()

	if slot0.requestDic.SD then
		slot0:GetLoader():CancelRequest(slot0.requestDic.SD)

		slot0.requestDic.SD = nil
	end

	slot0.spineChar = nil
	slot0.model = nil
	slot0.name = nil

	slot0_0.super.Clear(slot0)
end

return slot0_0
