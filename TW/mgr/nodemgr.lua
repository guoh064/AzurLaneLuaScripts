local slot0_0, slot1_0, slot2_0
pg = pg or {}
slot0_0 = singletonClass("NodeMgr")
pg.NodeMgr = slot0_0

slot0_0.Ctor = function(slot0)
end

slot0_0.NodeBase = {}

slot0_0.RigisterNode = function(slot0, slot1)
	slot0_0.NodeBase[slot0] = slot1
end

slot0_0.Ctor = function(slot0)
end

slot1_0 = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0.NodeBase[slot2[1]]

	if slot4 == nil then
		assert(false, "配置的节点不存在，检查“没配置串并”、“拼写错误”或“没补include”~ ：" .. slot2[1])

		return
	end

	slot3:Add(slot4.New(slot1, slot2))
end

slot2_0 = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot11, slot12
	assert(type(slot2) == "table", "节点信息解析错误:" .. tostring(slot2))

	slot4 = slot2._parallel

	if slot4 == nil then
		slot1_0(slot0, slot1, slot2, slot3)

		return
	end

	if slot4 == true then
		slot5 = slot0_0.NodeBase.Guide.New(slot1)

		slot3:Add(slot5)

		for slot9, slot10 in ipairs(slot2) do
			slot11 = slot3.Center:NewSeq(slot9)

			slot1:AddSeq(slot11)

			slot12 = ys.Battle.NodeData.New(slot1:GetUnit(), {}, slot11)

			slot5:AddFollow(slot11, slot12)
			slot2_0(slot0, slot12, slot10, slot11)
		end
	else
		for slot8, slot9 in ipairs(slot2) do
			slot2_0(slot0, slot1, slot9, slot3)
		end
	end
end

slot0_0.GenNode = function(slot0, slot1, slot2, slot3)
	slot2_0(slot0, slot1, slot2, slot3)

	for slot7, slot8 in ipairs(slot1:GetAllSeq()) do
		slot8:Update()
	end
end
