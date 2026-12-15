local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("WorldBossItemList")
slot1_0 = 18
slot2_0 = -15
slot3_0 = 100

slot0.Ctor = function(slot0, slot1, slot2)
	local slot6
	slot0.tpl = slot2
	slot0.container = slot1
	slot0.angle = slot1_0
	slot0.space = slot2_0
	slot0.distance = slot3_0
	slot0.tplHeight = slot0.tpl.rect.height
	slot0.trigger = slot0.container:GetComponent(typeof(EventTriggerListener))
	slot0.hrzOffset = (slot0.tplHeight + slot0.space) / math.tan((90 - slot0.angle) * math.rad(1))
	slot6 = slot0.space
	slot0.capacity = math.ceil(slot0.container.parent.parent.rect.height / (slot0.tplHeight + slot6))

	for slot6 = 1, slot0.capacity do
		cloneTplTo(slot0.tpl, slot0.container, slot6)
	end

	slot0.OnSwitch = nil
	slot0.OnRelease = nil

	setActive(slot0.tpl, false)

	slot0.tweens = {}

	slot0:AddListener()
end

slot0.Make = function(slot0, slot1, slot2, slot3)
	slot0.OnInit = slot1
	slot0.OnSwitch = slot2
	slot0.OnRelease = slot3
end

slot0.ClearTweens = function(slot0)
	for slot4, slot5 in ipairs(slot0.tweens) do
		if LeanTween.isTweening(slot5) then
			LeanTween.cancel(slot5)
		end
	end

	slot0.tweens = {}
end

slot0.Align = function(slot0, slot1, slot2)
	slot0:ClearTweens()

	slot0.childs = {}
	slot0.padding = 0
	slot0.animFlag = false
	slot0.totalCnt = slot1
	slot0.index = 0
	slot0.value = slot2 and slot2 or 0
	slot0.midIndex = math.ceil(slot0.capacity * 0.5)
	slot0.ranges = {
		math.huge,
		math.huge,
		slot0.capacity - slot0.midIndex + 1,
		slot0.midIndex - 1
	}

	if slot1 < slot0.capacity then
		slot3 = math.floor(slot1 * 0.5) + 1
		slot0.ranges[1] = slot1 - slot3
		slot0.ranges[2] = slot3
	end

	slot0:InitList()
end

slot0.InitList = function(slot0)
	local slot1
	for slot4 = 1, slot0.capacity do
		slot5 = slot0.container:GetChild(slot4 - 1)
		slot5.localScale = Vector3.one

		slot5.gameObject:SetActive(true)
		table.insert(slot0.childs, {
			index = -9999,
			tr = slot5
		})
	end

	slot0.animTime = 0

	slot0:Switch()

	slot1 = slot0.value - 1
	slot2 = 1

	if slot0.totalCnt < slot0.capacity and slot0.ranges[2] < slot0.value then
		slot2 = -1
		slot1 = slot0.totalCnt - slot0.value + 1
	end

	for slot6 = 1, slot1 do
		slot0:Switch(slot2)
	end

	slot0:Release()

	slot0.animTime = 0.05
end

slot0.AddListener = function(slot0_1)
	local slot7, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot1_1 = Vector2.zero
	slot2_1 = 0
	slot3_1 = 0
	slot4_1 = 0
	slot5_1 = true

	slot6_1 = function(slot0)
		if slot0 > 0 then
			return slot0_1.index < slot0_1.ranges[2] - 1
		else
			return slot0_1.index > -slot0_1.ranges[1]
		end
	end

	slot7 = slot0_1.trigger

	slot7:AddBeginDragFunc(function (slot0, slot1)
		if slot0_1.animFlag then
			return
		end

		slot3_1 = 0
		slot2_1 = 0
		slot1_1 = slot1.position
		slot4_1 = slot1_1.y
		slot5_1 = true
	end)

	slot7 = slot0_1.trigger

	slot7:AddDragFunc(function (slot0, slot1)
		local slot2, slot3
		if slot0_1.animFlag then
			return
		end

		if slot1.position.y < slot4_1 and slot2_1 ~= 0 then
			slot2_1 = 0
			slot1_1 = slot1.position
		end

		if slot4_1 < slot1.position.y and slot3_1 ~= 0 then
			slot3_1 = 0
			slot1_1 = slot1.position
		end

		slot2 = slot1.position.y - slot1_1.y

		if not slot6_1(slot2) then
			slot5_1 = false

			return
		end

		slot3 = math.abs(slot2 / slot0_1.distance)

		if slot3_1 < slot3 then
			slot3_1 = slot3

			slot0_1:Switch(slot2)
		end

		if slot3 < slot2_1 then
			slot2_1 = slot3

			slot0_1:Switch(slot2)
		end

		slot4_1 = slot1_1.y
	end)

	slot7 = slot0_1.trigger

	slot7:AddDragEndFunc(function (slot0, slot1)
		if not slot5_1 then
			return
		end

		slot0_1:Release()
	end)
end

slot0.RefreshChildPos = function(slot0_1, slot1)
	local slot2, slot8, slot11, slot12
	slot0_1.padding = 0
	slot0_1.animFlag = true
	slot2 = slot0_1.midIndex

	for slot6 = 1, #slot0_1.childs do
		local slot7_1
		slot7_1 = slot0_1.childs[slot6].tr

		if not IsNil(slot7_1) then
			local slot10_1
			slot8 = slot6 - 1

			if slot6 == slot2 or slot6 == slot2 + 1 then
				slot0_1.padding = slot0_1.padding + math.abs(slot0_1.space) * 2
			end

			if slot0_1.totalCnt == 0 then
				slot0_1.padding = 0
			end

			slot10_1 = Vector3(-slot0_1.hrzOffset * slot8 - slot0_1.padding / math.tan((90 - slot0_1.angle) * math.rad(1)), -1 * (slot0_1.tplHeight + slot0_1.space) * slot8 - slot0_1.padding, 0)
			slot11 = slot10_1

			if slot1 and slot10_1.y < slot7_1.localPosition.y then
				slot11 = Vector3(slot0_1.hrzOffset, slot0_1.tplHeight + slot0_1.space, 0)
			elseif not slot1 and slot7_1.localPosition.y < slot10_1.y then
				slot7_1.localPosition = Vector3(slot0_1.hrzOffset, slot0_1.tplHeight + slot0_1.space, 0)
			end

			if slot6 == slot2 or slot0_1.animTime <= 0 then
				slot7_1:SetAsLastSibling()

				slot7_1.localPosition = slot10_1
			end

			table.insert(slot0_1.tweens, slot7_1.gameObject)

			slot12 = LeanTween.moveLocal(slot7_1.gameObject, slot11, slot0_1.animTime)

			slot12:setOnComplete(System.Action(function ()
				if not IsNil(slot7_1) then
					slot7_1.localPosition = slot10_1
				end

				slot0_1.animFlag = false
			end))
		end
	end
end

slot0.Switch = function(slot0, slot1)
	local slot2, slot3, slot5
	if slot1 then
		slot2 = table.remove(slot0.childs, slot1 > 0 and 1 or #slot0.childs)
		slot3 = table.insert
		slot4 = slot0.childs
		slot5 = slot1 > 0 and #slot0.childs + 1

		slot3(slot4, slot5 or 1, slot2)

		slot0.index = (slot1 > 0 and 1 or -1) + slot0.index
	end

	slot2 = 0
	slot3 = 0

	if slot0.totalCnt < slot0.capacity then
		slot3 = math.min(slot0.ranges[4] - slot0.ranges[1] - slot0.index, slot0.ranges[4])
		slot2 = math.min(slot0.ranges[3] - slot0.ranges[2] + slot0.index, slot0.ranges[3])
	end

	slot4 = slot0.index % slot0.totalCnt

	for slot8, slot9 in ipairs(slot0.childs) do
		slot10 = slot9.index
		slot11 = slot8 - slot0.midIndex

		if slot3 > 0 and slot8 <= slot3 or slot2 > 0 and slot2 > slot0.capacity - slot8 then
			slot9.index = -1
		else
			slot9.index = (slot11 + slot4) % slot0.totalCnt
		end

		if slot10 ~= slot9.index and slot0.OnInit then
			slot0.OnInit(slot9.tr, slot9.index)
		end
	end

	slot0:RefreshChildPos((slot1 or 0) > 0)

	slot5 = slot0.childs[slot0.midIndex]

	if slot0.OnSwitch ~= nil then
		slot0.OnSwitch(slot5.tr, slot5.index)
	end
end

slot0.SliceTo = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot4_1
	if slot0_1.animFlag then
		return
	end

	slot2 = -1

	for slot6, slot7 in ipairs(slot0_1.childs) do
		if slot7.tr == slot1 then
			slot2 = slot6

			break
		end
	end

	if slot2 == -1 then
		return
	end

	slot3 = slot2 - slot0_1.midIndex
	slot4_1 = Mathf.Sign(slot3)
	slot5 = {}

	for slot9 = 1, math.abs(slot3) do
		table.insert(slot5, function (slot0)
			slot0_1:Switch(slot4_1)
			Timer.New(slot0, slot0_1.animTime * 2, 1):Start()
		end)
	end

	seriesAsync(slot5, function ()
		slot0_1:Release()
	end)
end

slot0.Release = function(slot0)
	slot1 = slot0.childs[slot0.midIndex]

	if slot0.OnRelease ~= nil then
		slot0.OnRelease(slot1.tr, slot1.index)
	end
end

slot0.Dispose = function(slot0)
	slot0:ClearTweens()

	slot0.OnSwitch = nil
	slot0.OnRelease = nil
	slot0.OnInit = nil
end

return slot0
