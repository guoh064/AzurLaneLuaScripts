local slot0_0
slot0_0 = class("EnemyChaser", import("view.miniGame.gameView.RyzaMiniGame.character.MoveEnemy"))
slot0_0.WeaponName = "Bullet"
slot0_0.ConfigSkillCD = 10
slot0_0.StatusOffset = {
	Attack_E = {
		1,
		0
	},
	Attack_N = {
		0,
		-1
	},
	Attack_W = {
		-1,
		0
	},
	Attack_S = {
		0,
		1
	}
}

slot0_0.InitUI = function(slot0_1, slot1)
	slot0_0.super.InitUI(slot0_1, slot1)

	slot0_1.hp = slot1.hp or 1
	slot0_1.hpMax = slot0_1.hp
	slot0_1.speed = slot1.speed or 2
	slot0_1.skillCD = 0

	slot0_1.mainTarget:GetComponent(typeof(DftAniEvent)):SetTriggerEvent(function ()
		local slot0
		slot0 = slot0_1.StatusOffset[slot0_1.status]

		slot0_1.responder:Create({
			name = slot0_1.WeaponName,
			pos = {
				slot0_1.pos.x + slot0[1],
				slot0_1.pos.y + slot0[2]
			},
			realPos = {
				slot0_1.realPos.x + slot0[1],
				slot0_1.realPos.y + slot0[2]
			},
			mark = string.split(slot0_1.status, "_")[2]
		})
	end)
end

slot0_0.TimeTrigger = function(slot0, slot1)
	local slot2, slot3
	slot0_0.super.TimeTrigger(slot0, slot1)

	slot0.skillCD = slot0.skillCD - slot1

	if not slot0.lock and slot0.skillCD <= 0 and slot0.responder:SearchRyza(slot0, slot0.search) then
		slot2 = slot0.responder.reactorRyza.pos

		if (slot2.x == slot0.pos.x or slot2.y == slot0.pos.y) and (slot2 - slot0.pos):SqrMagnitude() >= 9 then
			slot3 = slot2 - slot0.pos

			if slot3.x > 0 then
				slot0:PlayAnim("Attack_E")
			elseif slot3.x < 0 then
				slot0:PlayAnim("Attack_W")
			elseif slot3.y > 0 then
				slot0:PlayAnim("Attack_S")
			elseif slot3.y < 0 then
				slot0:PlayAnim("Attack_N")
			end

			slot0.skillCD = slot0.ConfigSkillCD
		end
	end
end

return slot0_0
