local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0
slot0 = class("GameHallContainerUI")
slot1_0 = 4
slot2_0 = Vector3(0.7, 0.7, 0.7)
slot3_0 = "mingshi"
slot4_0 = 0.1
slot5_0 = 100
slot6_0 = 4
slot7_0, slot8_0 = nil
slot9_0 = 3256
slot10_0 = 1920
slot11_0 = {
	{
		"item3",
		"item3/spine"
	}
}
slot12_0 = {
	{
		bound = "item1/spine/bound",
		pos = "item1/spine/pos",
		spine = "item1/spine"
	},
	{
		bound = "item2/spine2/bound",
		pos = "item2/spine2/pos",
		spine = "item2/spine2"
	},
	{
		bound = "item2/spine3/bound",
		pos = "item2/spine3/pos",
		spine = "item2/spine3"
	},
	{
		bound = "item4/spine1/bound",
		pos = "item4/spine1/pos",
		spine = "item4/spine1"
	},
	{
		bound = "item4/spine2/bound",
		pos = "item4/spine2/pos",
		spine = "item4/spine2"
	},
	{
		bound = "item6/spine1/bound",
		pos = "item6/spine1/pos",
		spine = "item6/spine1"
	},
	{
		bound = "item6/spine2/bound",
		pos = "item6/spine2/pos",
		spine = "item6/spine2"
	}
}

slot0.Ctor = function(slot0)
	local slot2
	slot2 = getProxy(BayProxy):getShips()
	slot0.shipNames = {}

	for slot6 = 1, #slot2 do
		if not table.contains(slot0.shipNames, slot2[slot6].name) then
			table.insert(slot0.shipNames, slot2[slot6]:getPrefab())
		end
	end

	if slot1_0 > #slot0.shipNames then
		slot1_0 = #slot0.shipNames
	end
end

slot0.InitUI = function(slot0_1, slot1)
	local slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot9_1
	slot0_1.container = slot1
	slot7_0 = {
		slot10_0 - slot9_0 + pg.UIMgr.GetInstance().uiCamera.gameObject.transform:Find("Canvas").sizeDelta.x - slot10_0,
		0
	}
	slot8_0 = {
		0,
		0
	}
	slot0_1.container = slot1
	slot0_1.content = findTF(slot0_1.container, "content")
	slot0_1.pos = findTF(slot0_1.content, "pos")
	slot0_1.boundContainer = findTF(slot0_1.content, "bound")
	slot0_1.charContentEvents = {}
	slot0_1.charContentCollider = {}
	slot8 = AutoLoader
	slot0_1._loader = pg.AutoLoaderMgr.GetInstance():GetAutoLoader(nil, slot8)
	slot0_1.items = {}

	for slot8 = 0, slot0_1.pos.childCount - 1 do
		table.insert(slot0_1.items, slot0_1.pos:GetChild(slot8))
	end

	slot0_1.sitItems = {}

	for slot8 = 1, #slot12_0 do
		slot9_1 = slot12_0[slot8]
		slot11 = GetComponent(findTF(slot0_1.pos, slot9_1.spine), typeof(SpineAnimUI))
		slot12 = GetComponent(findTF(slot0_1.pos, slot9_1.bound), typeof(BoxCollider2D))
		slot13 = slot0_1.pos:InverseTransformPoint(slot12.bounds.min)
		slot14 = slot0_1.pos:InverseTransformPoint(slot12.bounds.max)

		table.insert(slot0_1.sitItems, {
			sit = false,
			pos = findTF(slot0_1.pos, slot9_1.pos),
			min = slot13,
			max = slot14,
			anim = slot11
		})
	end

	slot0_1.chars = {}

	for slot8 = 1, slot1_0 do
		slot9_1 = slot8
		slot11 = SpineAnimChar.New()

		slot11:SetPaint(table.remove(slot0_1.shipNames, math.random(1, #slot0_1.shipNames)))
		slot11:Load(true, function (slot0)
			local slot2, slot3, slot4, slot7
			slot0:SetAction("stand2", 0)
			slot0:SetParent(slot0_1.pos)
			slot0:SetLocalScale(slot2_0)

			slot2 = GetComponent(findTF(slot0_1.boundContainer, tostring(slot9_1)), typeof(BoxCollider2D))
			slot3 = slot0_1.pos:InverseTransformPoint(slot2.bounds.min)
			slot4 = slot0_1.pos:InverseTransformPoint(slot2.bounds.max)
			slot7 = slot0_1

			slot0:SetAnchoredPosition(slot7:getTargetPos(slot3, slot4))
			table.insert(slot0_1.chars, {
				model = slot0,
				vel = Vector2(0, 0),
				bound = {
					slot3.x,
					slot3.y,
					slot4.x,
					slot4.y
				},
				min = slot3,
				max = slot4,
				pos = slot0:GetAnchoredPosition(),
				curScale = slot0:GetLocalScale()
			})
			table.insert(slot0_1.items, tf(slot0:GetModel()))
		end)
	end

	slot0_1.bataiTf = findTF(slot0_1.pos, "batai")
	slot0_1.coinChar = nil
	slot5 = slot0_1._loader

	slot9 = function(slot0)
		slot0_1.coinChar = tf(slot0)

		tf(slot0):GetComponent(typeof(SpineAnimUI)):SetAction("stand2", 0)
		setParent(tf(slot0), findTF(slot0_1.bataiTf, "char"))
		setLocalScale(slot0, slot2_0)
	end

	slot5:GetSpineChar(slot3_0, true, slot9)

	slot0_1.content.anchoredPosition = Vector2(0, 0)
	slot5 = GetOrAddComponent(slot0_1.content, typeof(EventTriggerListener))
	slot0_1.velocityXSmoothing = Vector2(0, 0)
	slot0_1.offsetPosition = slot0_1.content.anchoredPosition

	slot5:AddBeginDragFunc(function (slot0, slot1)
		slot0_1.prevPosition = slot1.position
		slot0_1.scenePosition = slot0_1.content.anchoredPosition
		slot0_1.velocityXSmoothing = Vector2(0, 0)
		slot0_1.offsetPosition = slot0_1.content.anchoredPosition
	end)
	slot5:AddDragFunc(function (slot0, slot1)
		slot0_1.offsetPosition.x = slot1.position.x - slot0_1.prevPosition.x + slot0_1.scenePosition.x
		slot0_1.offsetPosition.y = slot1.position.y - slot0_1.prevPosition.y + slot0_1.scenePosition.y
		slot0_1.offsetPosition.x = slot7_0[2] < slot0_1.offsetPosition.x and slot7_0[2] or slot0_1.offsetPosition.x
		slot0_1.offsetPosition.x = slot0_1.offsetPosition.x < slot7_0[1] and slot7_0[1] or slot0_1.offsetPosition.x
		slot0_1.offsetPosition.y = slot8_0[2] < slot0_1.offsetPosition.y and slot8_0[2] or slot0_1.offsetPosition.y
		slot0_1.offsetPosition.y = slot0_1.offsetPosition.y < slot8_0[1] and slot8_0[1] or slot0_1.offsetPosition.y
	end)
	slot5:AddDragEndFunc(function (slot0, slot1)
	end)

	slot0_1.clickItems = {}

	for slot9 = 1, #slot11_0 do
		local slot11_1
		slot10 = findTF(slot0_1.pos, slot11_0[slot9][1])
		slot11_1 = GetComponent(findTF(slot0_1.pos, slot11_0[slot9][2]), typeof(SpineAnimUI))

		table.insert(slot0_1.clickItems, {
			time = 0,
			tf = slot10,
			anim = slot11_1
		})
		onButton(slot0_1._event, slot10, function ()
			if slot0_1:checkClickTime(slot11_1) then
				slot0_1:setAnimAction(slot11_1, "action", 1, "normal")
			end
		end)
	end
end

slot0.setCharSit = function(slot0, slot1, slot2)
	local slot3
	if slot1.sitFlag or slot2.sitFlag then
		return
	end

	slot3 = slot1.model
	slot1.curScale.x = slot2_0.x

	slot3:SetLocalScale(slot1.curScale)
	slot0:setCharAction(slot3, "sit", 0, nil)
	slot0:setAnimAction(slot2.anim, "sit", 0, nil)

	slot1.curAction = "sit"
	slot2.curAction = "sit"
	slot1.target = nil
	slot1.sitItem = slot2
	slot1.sitFlag = true
	slot1.time = math.random(10, 20)
	slot1.vel = Vector2(0, 0)
	slot2.sitFlag = true

	slot1.model:SetParent(slot2.pos)
	slot1.model:SetAnchoredPosition(Vector2(0, 0))
end

slot0.stopCharSit = function(slot0, slot1)
	slot1.sitItem.sitFlag = false

	slot0:setCharAction(slot1.model, "walk", 0, nil)
	slot0:setAnimAction(slot1.sitItem.anim, "normal", 0, nil)

	slot1.sitItem = nil
	slot1.sitFlag = false

	slot1.model:SetParent(slot0.pos)
	slot1.model:SetAnchoredPosition(slot1.pos)
end

slot0.checkClickTime = function(slot0, slot1)
	for slot5 = 1, #slot0.clickItems do
		if slot0.clickItems[slot5].anim == slot1 and (slot0.clickItems[slot5].time == 0 or slot0.clickItems[slot5].time < Time.realtimeSinceStartup) then
			slot0.clickItems[slot5].time = Time.realtimeSinceStartup + 2

			return true
		end
	end

	return false
end

slot0.step = function(slot0)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot4 = slot0.offsetPosition
	slot0.content.anchoredPosition, slot0.velocityXSmoothing = Vector2.SmoothDamp(slot0.content.anchoredPosition, slot4, slot0.velocityXSmoothing, slot4_0)

	for slot4 = 1, #slot0.chars do
		slot5 = slot0.chars[slot4]
		slot6 = slot5.time
		slot7 = slot5.pos

		if not slot6 or slot6 <= 0 then
			if slot5.sitFlag then
				slot0:stopCharSit(slot5)
			elseif math.random(1, 10) > 5 then
				slot8 = slot0:getTargetPos(slot5.min, slot5.max)
				slot9 = slot0:getVel(slot7, slot8)
				slot5.target = slot8
				slot5.vel = slot9
			end

			slot5.time = math.random(1, slot6_0)
		end

		if slot5.target and not slot5.sitFlag then
			slot8 = {
				slot5.vel.x * slot5_0 * Time.deltaTime,
				slot5.vel.y * slot5_0 * Time.deltaTime
			}

			if slot8[1] ~= 0 then
				slot5.pos.x = slot5.pos.x + slot8[1]
			end

			if slot8[2] ~= 0 then
				slot5.pos.y = slot5.pos.y + slot8[2]
			end

			slot9 = slot5.bound

			if slot5.pos.x < slot9[1] then
				slot5.pos.x = slot9[1]
				slot5.vel.x = 0
			end

			if slot9[3] < slot5.pos.x then
				slot5.pos.x = slot9[3]
				slot5.vel.x = 0
			end

			if slot5.pos.y < slot9[2] then
				slot5.pos.y = slot9[2]
				slot5.vel.y = 0
			end

			if slot9[4] < slot5.pos.y then
				slot5.pos.y = slot9[4]
				slot5.vel.y = 0
			end

			slot5.model:SetAnchoredPosition(slot5.pos)

			slot10 = slot5.target

			if math.abs(slot5.target.x - slot5.pos.x) < 10 then
				slot5.vel.x = 0
			end

			if math.abs(slot5.target.y - slot5.pos.y) < 10 then
				slot5.vel.y = 0
			end
		end

		slot8 = true
		slot9 = slot5.sitFlag

		if slot5.vel.x == 0 and slot5.vel.y == 0 then
			slot5.time = slot5.time - Time.deltaTime
			slot8 = false
		end

		if not slot8 and slot5.target then
			slot5.target = nil
		end

		if not slot5.sitFlag and not slot8 then
			slot5.ableSit = true
		end

		if slot5.vel.x ~= 0 then
			slot10 = slot5.vel.x > 0 and 1 or -1

			if math.sign(slot5.curScale.x) ~= slot10 then
				slot5.curScale.x = slot10 * slot2_0.x

				slot5.model:SetLocalScale(slot5.curScale)
			end
		end

		if slot8 then
			if slot5.curAction ~= "walk" then
				slot5.curAction = "walk"

				slot5.model:SetAction("walk", 0)
			end
		elseif slot9 then
			if slot5.curAction ~= "sit" then
				slot5.curAction = "sit"

				slot5.model:SetAction("sit", 0)
			end
		elseif slot5.curAction ~= "stand2" then
			slot5.curAction = "stand2"

			slot5.model:SetAction("stand2", 0)
		end

		if slot8 then
			slot0:checkCharSit(slot5)
		end
	end

	table.sort(slot0.items, function (slot0, slot1)
		if slot0.anchoredPosition.y < slot1.anchoredPosition.y then
			return true
		end
	end)

	for slot4, slot5 in ipairs(slot0.items) do
		slot5:SetAsFirstSibling()
	end
end

slot0.checkCharSit = function(slot0, slot1)
	local slot2, slot7, slot8, slot9
	if not slot1.ableSit then
		return
	end

	slot2 = slot1.pos

	for slot6 = 1, #slot0.sitItems do
		slot7 = slot0.sitItems[slot6]
		slot8 = slot7.min
		slot9 = slot7.max

		if slot8.x < slot2.x and slot2.x < slot9.x and slot8.y < slot2.y and slot2.y < slot9.y then
			if math.random(1, 10) > 7 then
				print("角色想坐下")
				slot0:setCharSit(slot1, slot7)
			else
				slot1.ableSit = false

				print("角色不想坐下")
			end
		end
	end
end

slot0.getVel = function(slot0, slot1, slot2)
	slot3 = math.atan(math.abs(slot2.y - slot1.y) / math.abs(slot2.x - slot1.x))

	return Vector2(math.cos(slot3) * (slot1.x < slot2.x and 1 or -1), math.sin(slot3) * (slot1.y < slot2.y and 1 or -1))
end

slot0.setCharAction = function(slot0, slot1_1, slot2, slot3_1, slot4_1)
	slot1_1:SetActionCallBack(nil)
	slot1_1:SetAction(slot2, 0)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" and slot3_1 == 1 then
			slot1_1:SetActionCallBack(nil)
			slot1_1:SetAction(slot4_1, 0)
		end
	end)
end

slot0.setAnimAction = function(slot0, slot1_1, slot2, slot3_1, slot4_1)
	slot1_1:SetActionCallBack(nil)
	slot1_1:SetAction(slot2, 0)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" and slot3_1 == 1 then
			slot1_1:SetActionCallBack(nil)
			slot1_1:SetAction(slot4_1, 0)
		end
	end)
end

slot0.getTargetPos = function(slot0, slot1, slot2)
	return Vector2(slot1.x + math.random(1, tonumber(slot2.x) - tonumber(slot1.x)), slot1.y + math.random(1, tonumber(slot2.y) - tonumber(slot1.y)))
end

slot0.isPointInMatrix = function(slot0, slot1, slot2, slot3, slot4, slot5)
	return slot0:getCross(slot1, slot2, slot5) * slot0:getCross(slot3, slot4, slot5) >= 0 and slot0:getCross(slot2, slot3, slot5) * slot0:getCross(slot4, slot1, slot5) >= 0
end

slot0.Dispose = function(slot0)
	if slot0._loader then
		pg.AutoLoaderMgr.GetInstance():ReleaseAutoLoader(tostring(slot0._loader))

		slot0._loader = nil
	end

	if slot0.chars and #slot0.chars > 0 then
		for slot4 = 1, #slot0.chars do
			slot0.chars[slot4].model:Dispose()
		end

		slot0.chars = nil
	end
end

return slot0
