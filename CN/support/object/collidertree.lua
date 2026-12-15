local slot3, slot0_0, slot1_0, slot2_0, slot4_0, slot5_0, slot6_0
pg = pg or {}
slot0_0 = math.max
slot1_0 = math.min
slot2_0 = pg
slot3 = slot2_0.CldNode
slot4_0 = table
slot2_0.CldArea = class("CldArea")

slot2_0.CldArea.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.min = slot1
	slot0.max = slot2
	slot0.center = (slot1 + slot2):Mul(0.5)
	slot0.father = slot3

	if slot3 then
		slot0.level = slot3.level + 1
	else
		slot0.level = 1
	end

	slot0.isLeaf = true
	slot0.childs = {}
	slot0.nodes = {}
end

slot2_0.CldArea.AddNode = function(slot0, slot1)
	slot4_0.insert(slot0.nodes, slot1)

	slot1.area = slot0
end

slot2_0.CldArea.InArea = function(slot0, slot1, slot2)
	if slot1.x < slot0.min.x or slot1.y < slot0.min.y then
		return false
	end

	if slot0.max.x < slot2.x or slot0.max.y < slot2.y then
		return false
	end

	return true
end

slot2_0.CldArea.GetAreaIndex = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot0.center
	slot4 = slot3.x <= slot1.x and 0 or 2
	slot5 = slot3.x <= slot2.x and 0 or 2

	if slot4 ~= slot5 then
		return 0
	end

	slot4 = slot4 + (slot3.z <= slot1.z and 1 or 2)
	slot6 = slot3.z <= slot2.z and 1 or 2

	return slot4 == slot5 + slot6 and slot4 or 0
end

slot5_0 = class("ColliderTree")
slot2_0.ColliderTree = slot5_0
slot5_0.MaxLayer = 3
slot6_0 = 6

slot5_0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0.name = slot1
	slot0.root = slot2_0.CldArea.New(slot2, slot3, nil)
	slot0.MaxLayer = slot4
	slot0.cldStack = {}
end

slot5_0.Insert = function(slot0, slot1)
	local slot2
	slot2 = slot1.area

	if slot2 then
		slot4_0.removebyvalue(slot2.nodes, slot1)
	end

	slot0:_insert(slot1, slot0:_findParent(slot1, slot0.root))
end

slot5_0._findParent = function(slot0, slot1, slot2)
	local slot5
	slot3 = slot1.min
	slot4 = slot1.max
	slot5 = nil

	while not slot2.isLeaf do
		slot5 = slot2:GetAreaIndex(slot3, slot4)

		if slot5 < 1 then
			break
		end

		slot2 = slot2.childs[slot5]
	end

	return slot2
end

slot5_0._insert = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot10, slot11
	slot3 = nil

	if not slot2.isLeaf or #slot2.nodes < slot6_0 or slot0.MaxLayer <= slot2.level then
		slot2:AddNode(slot1)

		return
	end

	slot2.isLeaf = false
	slot4 = slot2.center
	slot5 = slot2.max
	slot6 = slot2.min
	slot2.childs[1] = slot2_0.CldArea.New(slot4, slot5, slot2)
	slot2.childs[2] = slot2_0.CldArea.New(Vector3(slot4.x, 0, slot6.z), Vector3(slot5.x, 0, slot4.z), slot2)
	slot2.childs[3] = slot2_0.CldArea.New(Vector3(slot6.x, 0, slot4.z), Vector3(slot4.x, 0, slot5.z), slot2)
	slot10 = slot4
	slot2.childs[4] = slot2_0.CldArea.New(slot6, slot10, slot2)

	for slot10 = #slot2.nodes, 1, -1 do
		slot11 = slot2.nodes[slot10]
		slot3 = slot2:GetAreaIndex(slot11.min, slot11.max)

		if slot3 > 0 then
			slot2.childs[slot3]:AddNode(slot11)
			slot4_0.remove(slot2.nodes, slot10)
		end
	end

	slot3 = slot2:GetAreaIndex(slot1.min, slot1.max)

	if slot3 > 0 then
		slot2.childs[slot3]:AddNode(slot1)
	else
		slot2:AddNode(slot1)
	end
end

slot5_0.Update = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1.area

	if slot2 == nil then
		return
	end

	slot3 = slot1.min
	slot4 = slot1.max

	while slot2.father do
		if slot2:InArea(slot3, slot4) then
			break
		end

		slot2 = slot2.father
	end

	slot5 = slot0:_findParent(slot1, slot2)

	if slot5 ~= slot1.area then
		slot4_0.removebyvalue(slot1.area.nodes, slot1)
		slot0:_insert(slot1, slot5)
	end
end

slot5_0.Remove = function(slot0, slot1)
	local slot2
	slot2 = slot1.area

	if not slot2 then
		return
	end

	slot4_0.removebyvalue(slot2.nodes, slot1)

	slot1.area = nil
end

slot5_0.Intersect = function(slot0, slot1, slot2, slot3)
	return slot0.x <= slot3.x and slot2.x <= slot1.x and slot0.z <= slot3.z and slot2.z <= slot1.z
end

slot5_0.CylinderCheck = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	if not slot0.cylinder and not slot1.cylinder then
		return true
	end

	if slot0.cylinder and slot1.cylinder then
		slot2 = slot0.center.x - slot1.center.x
		slot3 = slot0.center.z - slot1.center.z
		slot4 = slot0.range + slot1.range

		return slot2 * slot2 + slot3 * slot3 <= slot4 * slot4
	end

	slot2 = slot0.cylinder
	slot2 = slot2 and slot0 or slot1
	slot3 = slot2.range
	slot4 = slot2.center.x
	slot5 = slot2.center.z
	slot6 = slot0.cylinder
	slot6 = slot6 and slot1 or slot0

	if slot6.min.x <= slot4 and slot4 <= slot6.max.x then
		return slot5 >= slot6.min.z - slot3 and slot5 <= slot6.max.z + slot3
	elseif slot6.min.z <= slot5 and slot5 <= slot6.max.z then
		return slot4 >= slot6.min.x - slot3 and slot4 <= slot6.max.x + slot3
	else
		slot7, slot8 = nil
		slot7 = slot4 < slot6.min.x and slot6.min.x - slot4 or slot6.max.x - slot4
		slot8 = slot5 < slot6.min.z and slot6.min.z - slot5 or slot6.max.z - slot5

		return slot7 * slot7 + slot8 * slot8 < slot3 * slot3
	end
end

slot5_0.getTime = function(slot0, slot1, slot2)
	local slot3
	slot3 = 0

	if slot2.x ~= 0 then
		slot3 = slot0_0(0, (slot0_0(slot0.min.x, slot1.min.x) - slot1_0(slot0.max.x, slot1.max.x)) / slot2.x)
	end

	if slot2.z ~= 0 then
		slot3 = slot0_0(slot3, (slot0_0(slot0.min.z, slot1.min.z) - slot1_0(slot0.max.z, slot1.max.z)) / slot2.z)
	end

	return slot3
end

slot5_0.GetCldList = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9
	slot3 = slot1.min
	slot4 = slot1.max
	slot5 = nil
	slot6 = slot0.root
	slot7 = {}

	while not slot6.isLeaf do
		slot5 = slot6:GetAreaIndex(slot3, slot4)

		if slot5 < 1 then
			break
		end

		for slot11, slot12 in ipairs(slot6.nodes) do
			if slot5_0.Intersect(slot12.min, slot12.max, slot3, slot4) and slot5_0.CylinderCheck(slot1, slot12) then
				slot4_0.insert(slot7, slot12)
			end
		end

		slot6 = slot6.childs[slot5]
	end

	slot8 = slot0.cldStack

	slot4_0.insert(slot8, slot6)

	while #slot8 > 0 do
		slot9 = slot4_0.remove(slot8)

		for slot13, slot14 in ipairs(slot9.nodes) do
			if slot5_0.Intersect(slot14.min, slot14.max, slot3, slot4) and slot5_0.CylinderCheck(slot1, slot14) then
				slot4_0.insert(slot7, slot14)
			end
		end

		for slot13, slot14 in pairs(slot9.childs) do
			if slot14 ~= null and slot5_0.Intersect(slot14.min, slot14.max, slot3, slot4) then
				slot4_0.insert(slot8, slot14)
			end
		end
	end

	return slot7
end

slot5_0.GetCldListGradient = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot12, slot13, slot14, slot15, slot16, slot17, slot22, slot23, slot24, slot25, slot26
	slot5 = Vector3(math.cos(slot1), 0, math.sin(slot1))
	slot6 = Vector3.Cross(slot5, Vector3.up)
	slot7 = {
		1,
		2,
		3,
		4
	}
	slot7[1] = slot4 + slot6 * slot2 * -0.5
	slot7[2] = slot4 + slot6 * slot2 * 0.5
	slot8 = slot5 * slot3
	slot7[3] = slot7[2] + slot8
	slot7[4] = slot7[1] + slot8
	slot9 = slot2_0.CldNode.New()

	slot9:UpdateStaticBox(Vector3(slot1_0(slot7[1].x, slot7[2].x, slot7[3].x, slot7[4].x), 0, slot1_0(slot7[1].z, slot7[2].z, slot7[3].z, slot7[4].z)), Vector3(slot0_0(slot7[1].x, slot7[2].x, slot7[3].x, slot7[4].x), 0, slot0_0(slot7[1].z, slot7[2].z, slot7[3].z, slot7[4].z)))

	slot12 = slot0:GetCldList(slot9, nil)
	slot13 = slot5.x * slot5.z

	if slot13 == 0 then
		return slot12
	end

	slot14, slot15, slot16, slot17 = nil

	for slot21 = #slot12, 1, -1 do
		slot22 = slot12[slot21]

		if slot13 > 0 then
			slot14 = slot22.min
			slot15 = slot22.max
			slot16 = Vector3(slot14.x, 0, slot15.z)
			slot17 = Vector3(slot15.x, 0, slot14.z)
		else
			slot16 = slot22.min
			slot17 = slot22.max
			slot14 = Vector3(slot16.x, 0, slot17.z)
			slot15 = Vector3(slot17.x, 0, slot16.z)
		end

		slot23 = Vector3.Dot(slot5, slot14 - slot7[1])
		slot24 = Vector3.Dot(slot5, slot15 - slot7[1])

		if slot23 < 0 and slot24 < 0 or slot3 < slot23 and slot3 < slot24 then
			slot4_0.remove(slot12, slot21)
		else
			slot25 = Vector3.Dot(slot6, slot16 - slot7[1])
			slot26 = Vector3.Dot(slot6, slot17 - slot7[1])

			if slot25 < 0 and slot26 < 0 or slot2 < slot25 and slot2 < slot26 then
				slot4_0.remove(slot12, slot21)
			end
		end
	end

	return slot12
end

slot5_0.GetCldListEllipse = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot8
	slot4 = slot3.x
	slot5 = slot3.z
	slot6 = slot2_0.CldNode.New()

	slot6:UpdateStaticBox(Vector3(slot4 - slot1, 0, slot5 - slot2), Vector3(slot4 + slot1, 0, slot5 + slot2))

	slot8 = {}

	for slot12, slot13 in ipairs(slot0:GetCldList(slot6, nil)) do
		if ellipseIntersectsRect(slot4, slot5, slot1, slot2, slot13.min, slot13.max) then
			slot4_0.insert(slot8, slot13)
		end
	end

	return slot8
end

slot5_0.pointInEllipse = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot6 = slot0 - slot2
	slot7 = slot1 - slot3

	return slot6 * slot6 / (slot4 * slot4) + slot7 * slot7 / (slot5 * slot5) <= 1
end

slot5_0.lineIntersectsEllipse = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	local slot10, slot11, slot13, slot15, slot16
	slot1 = slot1 - slot5
	slot0 = slot0 - slot4
	slot8 = slot2 - slot4 - slot0
	slot9 = slot3 - slot5 - slot1
	slot10 = slot8 * slot8 / (slot6 * slot6) + slot9 * slot9 / (slot7 * slot7)
	slot11 = 2 * (slot0 * slot8 / (slot6 * slot6) + slot1 * slot9 / (slot7 * slot7))
	slot13 = slot11 * slot11 - 4 * slot10 * (slot0 * slot0 / (slot6 * slot6) + slot1 * slot1 / (slot7 * slot7) - 1)

	if slot13 < 0 then
		return false
	end

	slot14 = math.sqrt(slot13)
	slot15 = (-slot11 - slot14) / (2 * slot10)
	slot16 = (-slot11 + slot14) / (2 * slot10)

	return slot15 >= 0 and slot15 <= 1 or slot16 >= 0 and slot16 <= 1
end

slot5_0.ellipseIntersectsRect = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot7, slot8, slot9, slot10, slot15, slot16
	slot7 = slot0 + slot2
	slot8 = slot1 - slot3
	slot9 = slot1 + slot3

	if slot5.x < slot0 - slot2 or slot7 < slot4.x or slot5.z < slot8 or slot9 < slot4.z then
		return false
	end

	slot10 = {
		{
			slot4.x,
			slot4.z
		},
		{
			slot5.x,
			slot4.z
		},
		{
			slot5.x,
			slot5.z
		},
		{
			slot4.x,
			slot5.z
		}
	}

	for slot14, slot15 in ipairs(slot10) do
		if slot5_0.pointInEllipse(slot15[1], slot15[2], slot0, slot1, slot2, slot3) then
			return true
		end
	end

	if slot4.x <= slot0 and slot0 <= slot5.x and slot4.z <= slot1 and slot1 <= slot5.z then
		return true
	end

	for slot14 = 1, 4 do
		slot15 = slot10[slot14]
		slot16 = slot10[slot14 % 4 + 1]

		if slot5_0.lineIntersectsEllipse(slot15[1], slot15[2], slot16[1], slot16[2], slot0, slot1, slot2, slot3) then
			return true
		end
	end

	return false
end
