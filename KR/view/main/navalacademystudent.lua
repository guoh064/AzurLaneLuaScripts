local slot0_0
slot0_0 = class("NavalAcademyStudent")
slot0_0.ShipState = {
	Touch = "Touch",
	Idle = "Idle",
	Walk = "Walk"
}
slot0_0.normalSpeed = 15

slot0_0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform

	slot0:init()
end

slot0_0.init = function(slot0)
	slot0.chat = slot0._tf:Find("chat")
	slot0.chatFace = slot0.chat:Find("face")
	slot0.chatTask = slot0.chat:Find("task")
	slot0.chatFight = slot0.chat:Find("fight")
	slot0.clickArea = slot0._tf:Find("click")

	setActive(slot0.chat, true)
	setActive(slot0.clickArea, true)
end

slot0_0.attach = function(slot0)
	slot0.exited = false

	setActive(slot0._go, true)
	pg.DelegateInfo.New(slot0)
end

slot0_0.setPathFinder = function(slot0, slot1)
	slot0.pathFinder = slot1
end

slot0_0.setCallBack = function(slot0, slot1, slot2)
	slot0.onStateChange = slot1
	slot0.onTask = slot2
end

slot0_0.updateStudent = function(slot0_1, slot1, slot2)
	local slot3, slot6
	if slot1.hide then
		setActive(slot0_1._go, false)

		return
	end

	setActive(slot0_1._go, true)

	if slot0_1.shipVO == nil or slot0_1.shipVO.configId ~= slot1.configId then
		local slot5_1
		if slot0_1.model then
			slot0_1.model:Dispose()
		end

		slot0_1.prefab = slot1:getPrefab()
		slot3 = slot0_1.pathFinder
		slot0_1.currentPoint = slot3:getRandomPoint()
		slot3 = slot0_1.currentPoint.nexts
		slot5_1 = slot0_1.pathFinder
		slot0_1.targetPoint = slot5_1:getPoint(slot3[math.random(1, #slot3)])
		slot0_1._tf.anchoredPosition = Vector2.New(slot0_1.currentPoint.x, slot0_1.currentPoint.y)
		slot5_1 = slot0_1.prefab
		slot0_1.model = SpineAnimChar.New()
		slot6 = slot0_1.model

		slot6:SetPaint(slot5_1)

		slot6 = slot0_1.model

		slot6:Load(true, function (slot0)
			local slot1
			if slot5_1 ~= slot0_1.prefab then
				slot0:Dispose()

				return
			end

			slot1 = slot0_1.model

			slot1:SetLocalScale(Vector3(0.5, 0.5, 1))

			slot1 = slot0_1.model

			slot1:SetLocalPosition(Vector3.zero)

			slot1 = slot0_1.model

			slot1:SetParent(slot0_1._tf)

			slot1 = slot0_1.model

			slot1:SetSiblingIndex(1)

			slot1 = slot0_1

			slot1:updateState(slot0_0.ShipState.Idle)
			onButton(slot0_1, slot0_1.chat, function ()
				slot0_1:onClickShip()
			end)
		end)
	end

	onButton(slot0_1, slot0_1.clickArea, function ()
		if slot0_1.model then
			slot0_1:updateState(slot0_0.ShipState.Touch)
		end
	end)

	slot0_1.shipVO = slot1
	slot0_1.args = slot2

	setActive(slot0_1.chatFace, false)
	setActive(slot0_1.chatTask, false)
	setActive(slot0_1.chatFight, false)

	if slot0_1.shipVO.withShipFace then
		if slot2.showTips then
			setActive(slot0_1.chatTask, true)
		elseif slot2.currentTask and not slot2.currentTask:isFinish() and slot2.currentTask:getConfig("sub_type") == 29 then
			setActive(slot0_1.chatFight, true)
		else
			setActive(slot0_1.chatFace, true)
		end
	end
end

slot0_0.updateState = function(slot0, slot1)
	if slot0.state ~= slot1 then
		slot0.state = slot1

		slot0:updateAction()
		slot0:updateLogic()

		if slot0.onStateChange then
			slot0.onStateChange(slot0.state)
		end
	end
end

slot0_0.updateAction = function(slot0_1)
	local slot1
	if slot0_1.model then
		if slot0_1.state == slot0_0.ShipState.Walk then
			slot0_1.model:SetAction("walk", 0)
		elseif slot0_1.state == slot0_0.ShipState.Idle then
			slot0_1.model:SetAction("stand2", 0)
		elseif slot0_1.state == slot0_0.ShipState.Touch then
			slot1 = slot0_1.model

			slot1:SetAction("touch", 0)

			slot1 = slot0_1.model

			slot1:SetActionCallBack(function (slot0)
				slot0_1:updateState(slot0_0.ShipState.Idle)
			end)
		end
	end
end

slot0_0.updateLogic = function(slot0_1)
	local slot5
	slot0_1:clearLogic()

	if slot0_1.state == slot0_0.ShipState.Walk then
		local slot1_1, slot2_1
		slot1_1 = Vector3(slot0_1._tf.anchoredPosition.x, slot0_1._tf.anchoredPosition.y, 0)
		slot2_1 = Vector3(slot0_1.targetPoint.x, slot0_1.targetPoint.y, 0)
		slot5 = LeanTween.value(slot0_1._go, 0, 1, Vector3.Distance(slot1_1, slot2_1) / slot0_1.normalSpeed)
		slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
			local slot1, slot2, slot3, slot4
			slot0_1._tf.anchoredPosition3D = Vector3.Lerp(slot1_1, slot2_1, slot0)
			slot1 = slot0_1._tf.localScale
			slot2 = slot0_1.currentPoint.x < slot0_1.targetPoint.x and 1 or -1
			slot1.x = slot2
			slot0_1._tf.localScale = slot1
			slot3 = slot0_1.chat.localScale
			slot3.x = slot2
			slot0_1.chat.localScale = slot3
			slot4 = slot0_1.chat.anchoredPosition
			slot4.x = slot2 * math.abs(slot4.x)
			slot0_1.chat.anchoredPosition = slot4
		end))

		slot5:setOnComplete(System.Action(function ()
			local slot0
			slot0_1.currentPoint = slot0_1.targetPoint
			slot0 = slot0_1.currentPoint.nexts
			slot0_1.targetPoint = slot0_1.pathFinder:getPoint(slot0[math.random(1, #slot0)])

			slot0_1:updateState(slot0_0.ShipState.Idle)
		end))

		return
	end

	if slot0_1.state == slot0_0.ShipState.Idle then
		slot0_1.idleTimer = Timer.New(function ()
			slot0_1:updateState(slot0_0.ShipState.Walk)
		end, math.random(10, 20), 1)

		slot0_1.idleTimer:Start()
	elseif slot0_1.state == slot0_0.ShipState.Touch then
		slot0_1:onClickShip()
	end
end

slot0_0.onClickShip = function(slot0)
	if slot0.onTask then
		slot0.onTask(slot0.acceptTaskId, slot0.currentTask)
	end
end

slot0_0.clearLogic = function(slot0)
	LeanTween.cancel(slot0._go)

	if slot0.idleTimer then
		slot0.idleTimer:Stop()

		slot0.idleTimer = nil
	end
end

slot0_0.clear = function(slot0)
	slot0:clearLogic()

	if slot0.model then
		slot0.model:SetActionCallBack(nil)
		slot0.model:SetLocalScale(Vector3.one)
		slot0.model:Dispose()
	end

	slot0.shipVO = nil
	slot0.prefab = nil
	slot0.model = nil
	slot0.position = nil
	slot0.currentPoint = nil
	slot0.targetPoint = nil
	slot0.state = nil
end

slot0_0.detach = function(slot0)
	if not slot0.exited then
		setActive(slot0._go, false)
		pg.DelegateInfo.Dispose(slot0)
		slot0:clear()

		slot0.exited = true
	end
end

return slot0_0
