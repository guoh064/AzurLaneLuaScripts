local slot0_0
slot0_0 = class("EnemySmasher", import("view.miniGame.gameView.RyzaMiniGame.character.MoveEnemy"))
slot0_0.ConfigSkillCD = 10
slot0_0.ConfigSkillCount = 3
slot0_0.ImpackRange = 20

slot0_0.InitUI = function(slot0_1, slot1)
	slot0_0.super.InitUI(slot0_1, slot1)

	slot0_1.hp = slot1.hp or 2
	slot0_1.hpMax = slot0_1.hp
	slot0_1.speed = slot1.speed or 2

	eachChild(slot0_1.rtScale:Find("front"), function (slot0_2)
		slot0_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
			setActive(slot0_2, false)
		end)
	end)
	slot0_1.mainTarget:GetComponent(typeof(DftAniEvent)):SetTriggerEvent(function ()
		slot0_1.triggerCount = defaultValue(slot0_1.triggerCount, 0) + 1

		switch(slot0_1.triggerCount, {
			function ()
				setActive(slot0_1.rtScale:Find("front/EF_Bullet_UP"), true)
			end,
			function ()
				setActive(slot0_1.rtScale:Find("front/EF_Bullet_UP_High"), true)
			end
		})

		slot0_1.triggerCount = slot0_1.triggerCount % 2
	end)
	slot0_1.mainTarget:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
		switch(slot0_1.status, {
			Attack_S = function ()
				slot0_1.impackCD = 0
				slot0_1.impackCount = slot0_1.ConfigSkillCount
			end
		})

		slot0_1.lock = false

		if slot0_1.hp <= 0 then
			slot0_1:Destroy()
		end
	end)

	slot0_1.skillCD = 0
	slot0_1.impackCount = 0
end

slot0_0.TimeTrigger = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot0_0.super.TimeTrigger(slot0_1, slot1)

	slot0_1.skillCD = slot0_1.skillCD - slot1

	if not slot0_1.lock and slot0_1.skillCD <= 0 and slot0_1.responder:SearchRyza(slot0_1, slot0_1.search) and (slot0_1.responder.reactorRyza.pos - slot0_1.pos):SqrMagnitude() >= 4 then
		slot0_1:PlayAnim("Attack_S")

		slot0_1.skillCD = slot0_1.ConfigSkillCD
		slot0_1.skillCenterPos = slot0_1.responder.reactorRyza.realPos
	end

	slot2 = function()
		local slot0, slot1
		if slot0_1.responder.reactorRyza.hide then
			return false
		else
			slot0 = slot0_1.responder.reactorRyza.realPos - slot0_1.skillCenterPos
			slot1 = slot0.x * slot0.x < slot0_1.ImpackRange * slot0_1.ImpackRange / 4 and slot0.y * slot0.y < slot0_1.ImpackRange * slot0_1.ImpackRange / 4

			return slot1
		end
	end

	if slot0_1.impackCount > 0 then
		if slot2() then
			slot0_1.impackCD = slot0_1.impackCD - slot1

			if slot0_1.impackCD <= 0 then
				slot0_1.impackCount = slot0_1.impackCount - 1
				slot0_1.impackCD = 0.5
				slot3 = slot0_1.responder.reactorRyza.pos
				slot4 = slot0_1.responder.reactorRyza.realPos

				slot0_1.responder:Create({
					name = "Impack",
					pos = {
						slot3.x,
						slot3.y
					},
					realPos = {
						slot4.x,
						slot4.y
					}
				})
			end
		else
			slot0_1.impackCount = 0
			slot0_1.impackCD = nil
		end
	end
end

return slot0_0
