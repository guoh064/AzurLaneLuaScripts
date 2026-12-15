slot0 = class("GuildDynamicBgShip")

slot0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0._go = slot1.go
	slot0._tf = tf(slot0._go)
	slot0.parent = slot0._tf.parent
	slot0.path = slot1.path
	slot0.speed = 1
	slot0.stepCnt = 0
	slot0.scale = slot0._tf.localScale.x
	slot0.furnitures = slot1.furnitures
	slot0.interAction = nil
	slot0.interActionRatio = 10000 / GuildConst.MAX_DISPLAY_MEMBER_SHIP
	slot0.name = slot1.name
	slot0.isCommander = slot1.isCommander
	slot0.spineChar = slot1.char

	slot0:Init(slot1)
end

slot0.Init = function(slot0, slot1)
	slot0:SetPosition(slot1.grid, true)

	slot0.nameTF = slot0._tf:Find("name")
	slot0.nameTF.localScale = Vector3(1 / slot0.scale, 1 / slot0.scale, 1)
	slot0.nameTF.localPosition = Vector3(0, 300, 0)

	setText(slot0.nameTF, slot0.name)

	if slot0.isCommander then
		slot0.tagTF = slot0._tf:Find("tag")
		slot0.tagTF.localScale = Vector3(1 / slot0.scale, 1 / slot0.scale, 1)
		slot0.tagTF.localPosition = Vector3(0, 380, 0)
	end

	if not slot1.stand then
		slot0:AddRandomMove()
	end
end

slot0.SetOnMoveCallBack = function(slot0, slot1)
	slot0.callback = slot1
end

slot0.SetPosition = function(slot0, slot1, slot2)
	if slot0.exited then
		return
	end

	if slot0.grid then
		slot0.grid:UnlockAll()
	end

	slot0.grid = slot1

	if slot2 then
		slot0._tf.localPosition = slot0.grid:GetCenterPosition()

		slot0:SetAction("stand2")
	end

	if slot0.callback then
		slot0.callback()
	end
end

slot0.AddRandomMove = function(slot0_1)
	slot0_1.stepCnt = math.random(1, 10)
	slot0_1.timer = Timer.New(function ()
		slot0_1.timer:Stop()

		slot0_1.timer = nil

		slot0_1:StartMove()
	end, math.random(1, 8), 1)

	slot0_1.timer:Start()
end

slot0.IsCanWalkPonit = function(slot0, slot1)
	local slot2
	if not slot0.path[slot1.x] then
		return false
	end

	slot2 = slot0.path[slot1.x][slot1.y]

	if slot2 then
		return slot2:CanWalk()
	else
		return false
	end
end

slot0.GetMoveDir = function(slot0, slot1)
	if slot1.position.x < slot0.grid.position.x then
		return -1
	elseif slot0.grid.position.x < slot1.position.x then
		return 1
	end

	return slot0._tf.localScale.x < 0 and -1 or 1
end

slot0.StartMove = function(slot0_1)
	local slot1, slot2, slot4, slot5
	slot1 = slot0_1.grid
	slot2 = _.select(slot1:GetAroundGrids(), function (slot0)
		return slot0_1:IsCanWalkPonit(slot0)
	end)

	if not slot2 or #slot2 == 0 then
		slot0_1:AddRandomMove()
	else
		slot0_1.stepCnt = slot0_1.stepCnt - 1
		slot4 = slot2[math.random(1, #slot2)]
		slot5 = slot0_1.path[slot4.x][slot4.y]

		slot0_1:UpdateShipDir(slot0_1:GetMoveDir(slot5))
		slot0_1:MoveToGrid(slot5)
	end
end

slot0.MoveToGrid = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = function()
		slot0_1:SetAction("stand2")

		slot0_1.idleTimer = Timer.New(function ()
			slot0_1.idleTimer:Stop()

			slot0_1.idleTimer = nil

			slot0_1:AddRandomMove()
		end, math.random(3, 8), 1)

		slot0_1.idleTimer:Start()
	end

	slot0_1:MoveNext(slot1, false, function ()
		local slot0, slot1
		if slot0_1.stepCnt ~= 0 then
			slot0_1:StartMove()

			return
		end

		slot0, slot1 = slot0_1:CanInterAction(slot0_1.interActionRatio)

		if slot0 then
			slot0_1:MoveToFurniture(slot1)
		else
			slot2_1()
		end
	end)
end

slot0.MoveNext = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6
	if not slot2 and not slot1_1:CanWalk() then
		return
	end

	if slot0_1.exited then
		return
	end

	slot1_1:Lock()
	slot0_1:SetAction("walk")
	slot0_1:UpdateShipDir(slot0_1:GetMoveDir(slot1_1))

	slot5 = slot1_1:GetCenterPosition()
	slot6 = LeanTween.moveLocal(slot0_1._go, Vector3(slot5.x, slot5.y, 0), 1 / slot0_1.speed)

	slot6:setOnComplete(System.Action(function ()
		if slot0_1.exited then
			return
		end

		slot0_1:SetPosition(slot1_1)
		slot3_1()
	end))
end

slot0.MoveLeft = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.grid.position
	slot2 = Vector2(slot1.x - 1, slot1.y)
	slot3 = slot0_1.path[slot2.x]
	slot3 = slot3 and slot0_1.path[slot2.x][slot2.y]

	if slot3 then
		slot0_1:MoveNext(slot3, false, function ()
			slot0_1:SetAction("stand2")
		end)
	end
end

slot0.MoveRight = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.grid.position
	slot2 = Vector2(slot1.x + 1, slot1.y)
	slot3 = slot0_1.path[slot2.x]
	slot3 = slot3 and slot0_1.path[slot2.x][slot2.y]

	if slot3 then
		slot0_1:MoveNext(slot3, false, function ()
			slot0_1:SetAction("stand2")
		end)
	end
end

slot0.MoveDown = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.grid.position
	slot2 = Vector2(slot1.x, slot1.y - 1)
	slot3 = slot0_1.path[slot2.x]
	slot3 = slot3 and slot0_1.path[slot2.x][slot2.y]

	if slot3 then
		slot0_1:MoveNext(slot3, false, function ()
			slot0_1:SetAction("stand2")
		end)
	end
end

slot0.MoveUp = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.grid.position
	slot2 = Vector2(slot1.x, slot1.y + 1)
	slot3 = slot0_1.path[slot2.x]
	slot3 = slot3 and slot0_1.path[slot2.x][slot2.y]

	if slot3 then
		slot0_1:MoveNext(slot3, false, function ()
			slot0_1:SetAction("stand2")
		end)
	end
end

slot0.SetAction = function(slot0, slot1)
	if slot0.actionName == slot1 then
		return
	end

	slot0.actionName = slot1

	slot0.spineChar:SetAction(slot1, 0)
	slot0:NorDirByFather()
end

slot0.SetAsLastSibling = function(slot0)
	slot0._tf:SetAsLastSibling()
end

slot0.MoveToFurniture = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1[1]
	slot3 = slot1[2]

	slot2_1:Lock()

	for slot7, slot8 in ipairs(slot3) do
		slot0_1.path[slot8.x][slot8.y]:Lock()
	end

	slot0_1:MoveByPath(slot3, function ()
		slot0_1:InterActionFurniture(slot2_1)
	end)
end

slot0.UpdateNameAndTagDir = function(slot0, slot1)
	local slot2
	slot2 = 1 / slot0.scale * slot1

	if slot0.nameTF then
		slot0.nameTF.localScale = Vector3(slot2, 1 / slot0.scale, 1)
	end

	if slot0.isCommander and slot0.tagTF then
		slot0.tagTF.localScale = Vector3(slot2, 1 / slot0.scale, 1)
	end
end

slot0.UpdateShipDir = function(slot0, slot1)
	slot0._tf.localScale = Vector3(slot1 * slot0.scale, slot0.scale, slot0.scale)

	slot0:UpdateNameAndTagDir(slot1)
end

slot0.NorDirByFather = function(slot0)
	slot0:UpdateNameAndTagDir(slot0._tf.localScale.x < 0 and -1 or 1)
end

slot0.InterActionFurniture = function(slot0, slot1)
	local slot2, slot5
	setParent(slot0._tf, slot1._tf)

	slot2 = slot1:GetInteractionDir()

	slot0:UpdateShipDir(slot2)

	slot0._tf.anchoredPosition = slot1:GetInterActionPos()
	slot5 = nil

	if GuildDynamicFurniture.INTERACTION_MODE_SIT == slot1:GetInterActionMode() then
		slot5 = "sit"
	end

	assert(slot5)
	slot0:SetAction(slot5)
	slot0:UpdateShipDir(slot2)
	slot0:CancelInterAction(slot1)
end

slot0.CancelInterAction = function(slot0_1, slot1_1)
	slot0_1.interActionTimer = Timer.New(function ()
		slot0_1.interActionTimer:Stop()

		slot0_1.interActionTimer = nil

		slot1_1:Unlock()
		setParent(slot0_1._tf, slot0_1.parent)
		assert(slot0_1.grid)
		slot0_1:SetPosition(slot0_1.grid, true)
		slot0_1:NorDirByFather()
		slot0_1:AddRandomMove()
	end, math.random(15, 30), 1)

	slot0_1.interActionTimer:Start()
end

slot0.MoveByPath = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1) do
		table.insert(slot3, function (slot0)
			if slot0_1.exited then
				return
			end

			slot0_1:MoveNext(slot0_1.path[slot8_1.x][slot8_1.y], true, slot0)
		end)
	end

	seriesAsync(slot3, slot2)
end

slot0.SearchPoint = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot5_1
	slot3 = function(slot0, slot1, slot2_2, slot3)
		local slot4, slot5
		if _.any(slot0, function (slot0)
			return slot2_2 == slot0.point
		end) or _.any(slot1, function (slot0)
			return slot2_2 == slot0
		end) then
			return false
		end

		if slot0_1.path[slot2_2.x] then
			slot5 = slot2_2.y
			slot4 = slot0_1.path[slot2_2.x][slot5]

			return slot4 and slot4:CanWalk()
		end

		return false
	end

	slot4 = function(slot0)
		slot1 = {}

		table.insert(slot1, Vector2(slot0.x + 1, slot0.y))
		table.insert(slot1, Vector2(slot0.x - 1, slot0.y))
		table.insert(slot1, Vector2(slot0.x, slot0.y + 1))
		table.insert(slot1, Vector2(slot0.x, slot0.y - 1))

		return slot1
	end

	slot5_1 = function(slot0, slot1, slot2)
		return math.abs(slot2.x - slot0.x) + math.abs(slot2.y - slot0.y) < math.abs(slot2.x - slot1.x) + math.abs(slot2.y - slot1.y)
	end

	slot6 = {}
	slot7 = {}
	slot8 = {}
	slot9 = nil

	table.insert(slot6, {
		parent = 0,
		point = slot1
	})

	while #slot6 > 0 do
		slot10 = table.remove(slot6, 1)
		slot11 = slot10.point

		if slot11 == slot2_1 then
			slot9 = slot10

			break
		end

		table.insert(slot7, slot11)

		for slot15, slot16 in ipairs(slot4(slot11)) do
			if slot3(slot6, slot7, slot16, slot2_1) then
				table.insert(slot6, {
					point = slot16,
					parent = slot10
				})
			else
				if slot16 == slot2_1 then
					slot9 = slot10

					break
				end

				table.insert(slot7, slot16)
			end
		end

		table.sort(slot6, function (slot0, slot1)
			return slot5_1(slot0.point, slot1.point, slot2_1)
		end)
	end

	if slot9 then
		while slot9.parent ~= 0 do
			table.insert(slot8, 1, slot9.point)

			slot9 = slot9.parent
		end
	end

	return slot8
end

slot0.CanInterAction = function(slot0, slot1)
	local slot3, slot5, slot10, slot15, slot16
	if slot1 < math.random(1, 10000) then
		return false
	end

	slot3 = {}

	for slot7, slot8 in ipairs(slot0.furnitures) do
		if not slot8:BeLock() then
			table.insert(slot3, slot8)
		end
	end

	if #slot3 == 0 then
		return false
	end

	slot5 = slot3[math.random(1, #slot3)]
	slot7 = 999999
	slot8 = nil
	slot9 = slot0.grid.position

	for slot13, slot14 in ipairs(slot5:GetOccupyGrid()) do
		slot15 = slot14.position
		slot16 = math.abs(slot9.x - slot15.x) + math.abs(slot9.y - slot15.y)

		if slot7 > slot16 then
			slot7 = slot16
			slot8 = slot15
		end
	end

	slot10 = slot0:SearchPoint(slot0.grid.position, slot8)

	if not slot10 or #slot10 == 0 then
		return false
	end

	return true, {
		slot5,
		slot10
	}
end

slot0.Dispose = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot0.idleTimer then
		slot0.idleTimer:Stop()

		slot0.idleTimer = nil
	end

	if slot0.interActionTimer then
		slot0.interActionTimer:Stop()

		slot0.interActionTimer = nil
	end

	if not IsNil(slot0._go) and LeanTween.isTweening(slot0._go) then
		LeanTween.cancel(slot0._go)
	end

	if slot0.spineChar then
		slot0.spineChar:Dispose()

		slot0.spineChar = nil
	end

	Destroy(slot0.nameTF)

	if slot0.isCommander then
		Destroy(slot0.tagTF)
	end

	slot0.actionName = nil

	slot0:SetOnMoveCallBack()

	slot0.exited = true
end

return slot0
