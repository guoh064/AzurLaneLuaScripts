local slot0, slot1_0
slot0 = class("TowerClimbingPlayer")
slot1_0 = 0.6

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.map = slot1
	slot0.player = slot2
	slot0.action = ""
end

slot0.Init = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.player
	slot2_1 = slot2_1:GetShipName()

	TowerClimbingResMgr.GetPlayer(slot2_1, function (slot0)
		slot0_1.shipName = slot2_1

		slot0_1:OnLoaded(slot0)
		slot1_1()
	end)
end

slot0.OnLoaded = function(slot0_1, slot1)
	slot0_1._go = slot1
	slot0_1._tf = tf(slot1)
	slot0_1.rigbody = slot0_1._go:GetComponent(typeof(UnityEngine.Rigidbody2D))
	slot0_1.physics2DItem = slot0_1._go:GetComponent("Physics2DItem")

	slot0_1.physics2DItem.CollisionEnter:AddListener(function (slot0)
		local slot1
		slot1 = slot0_1.map:GetHitBlock(slot0.collider.gameObject)

		if slot1 and slot0.collider.name == TowerClimbingGameSettings.BLOCK_NAME and slot0.contacts.Length > 0 then
			slot0_1.map:SendEvent("EnterBlock", slot0.contacts[0], slot1.block.level)
		end

		if slot0.collider.name == TowerClimbingGameSettings.FIRE_NAME then
			slot0_1.map:SendEvent("EnterAttacker")
		end

		if slot0.collider.name == TowerClimbingGameSettings.STAB_NAME and slot0.otherCollider.name == "player" then
			Physics2D.IgnoreCollision(slot0.collider, slot0.otherCollider)
		end

		if slot0.collider.name == TowerClimbingGameSettings.STAB_NAME and slot0.otherCollider.name == TowerClimbingGameSettings.STAB_HURT_AREA then
			slot0_1.map:SendEvent("EnterAttacker")
		end

		if slot0.collider.name == TowerClimbingGameSettings.GROUND_NAME then
			slot0_1.map:SendEvent("EnterGround")
		end
	end)
	slot0_1.physics2DItem.CollisionStay:AddListener(function (slot0)
		local slot1
		slot1 = slot0.contacts:ToTable()

		if slot0.collider.name == TowerClimbingGameSettings.BLOCK_NAME then
			slot0_1.map:SendEvent("StayBlock", slot1, slot0_1.rigbody.velocity)
		end
	end)
	slot0_1.physics2DItem.CollisionExit:AddListener(function (slot0)
		local slot1
		slot1 = slot0_1.map:GetHitBlock(slot0.collider.gameObject)

		if slot0.collider.name == TowerClimbingGameSettings.BLOCK_NAME then
			slot0_1.map:SendEvent("ExitBlock", slot1.block.level)
		end
	end)

	slot0_1.spineAnim = slot0_1._go:GetComponent("SpineAnimUI")

	SetParent(slot1, slot0_1.map._tf:Find("game/block_play_con"))

	slot1.name = "player"
	slot0_1._tf.localScale = Vector3(slot1_0, slot1_0, 1)

	setActive(slot1, true)
end

slot0.AdjustVel = function(slot0, slot1)
	slot0.rigbody.velocity = slot0.rigbody.velocity + slot1
end

slot0.Jump = function(slot0, slot1)
	slot2 = slot0.rigbody.velocity
	slot0.rigbody.velocity = Vector2(slot0.rigbody.velocity.x, slot1)
end

slot0.MoveLeft = function(slot0, slot1)
	slot0:SetAction("walk")

	slot0._tf.localScale = Vector3(-slot1_0, slot1_0, 1)
	slot0.rigbody.velocity = Vector2(-slot1, slot0.rigbody.velocity.y)
end

slot0.MoveRight = function(slot0, slot1)
	slot0:SetAction("walk")

	slot0._tf.localScale = Vector3(slot1_0, slot1_0, 1)
	slot0.rigbody.velocity = Vector2(slot1, slot0.rigbody.velocity.y)
end

slot0.BeInjured = function(slot0, slot1)
	slot0.rigbody.velocity = slot0.rigbody.velocity + slot1
end

slot0.Idle = function(slot0)
	slot0:SetAction("stand2")
end

slot0.Dead = function(slot0)
	setActive(slot0._tf, false)
end

slot0.Invincible = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot0._tf:GetComponent("SkeletonGraphic")

	if slot1 then
		local slot3_1
		if slot0.timer then
			slot0.timer:Stop()

			slot0.timer = nil
		end

		slot3_1 = 0
		slot0.timer = Timer.New(function ()
			slot3_1 = slot3_1 + 1

			if slot3_1 % 2 == 0 then
				slot2_1.color = Color.New(1, 1, 1, 1)
			else
				slot2_1.color = Color.New(1, 0, 0, 1)
			end
		end, 0.3, -1)

		slot0.timer:Start()

		return
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot2_1.color = Color.New(1, 1, 1, 1)
end

slot0.ChangePosition = function(slot0, slot1)
	slot0._tf.anchoredPosition = slot0.map.blockContainer:InverseTransformVector(slot0.map.groundContainer:TransformVector(slot1))
end

slot0.BeFatalInjured = function(slot0_1, slot1_1)
	slot0_1.spineAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.spineAnim:SetActionCallBack(nil)
			slot1_1()
		end
	end)

	slot0_1.action = "dead"

	slot0_1.spineAnim:SetAction(slot0_1.action, 0)
end

slot0.SetAction = function(slot0, slot1)
	if slot0.action == slot1 then
		return
	end

	slot0.action = slot1

	slot0.spineAnim:SetAction(slot1, 0)
end

slot0.Dispose = function(slot0)
	slot0.spineAnim:SetActionCallBack(nil)

	if LeanTween.isTweening(slot0._go) then
		LeanTween.cancel(slot0._go)
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot0.shipName then
		TowerClimbingResMgr.ReturnPlayer(slot0.shipName, slot0._go)
	end
end

return slot0
