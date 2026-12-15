local slot2, slot0_0, slot1_0, slot3_0
slot0_0 = class("EnemyNavigator", import("view.miniGame.gameView.RyzaMiniGame.character.MoveEnemy"))
slot0_0.SkillDistance = 7

slot0_0.InitUI = function(slot0, slot1)
	slot0_0.super.InitUI(slot0, slot1)

	slot0.hp = slot1.hp or 2
	slot0.hpMax = slot0.hp
	slot0.speed = slot1.speed or 3
	slot0.skillCD = 0
	slot0.skillDis = 0
	slot0.rate = slot1.rate or 2
end

slot1_0 = {
	x = "y",
	y = "x"
}

slot0_0.TimeUpdate = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot9, slot10
	if slot0_1.skillDis > 0 then
		local slot7_1, slot8_1
		slot3 = slot0_1.dir * slot0_1:GetSpeedDis() * slot1 * slot0_1.rate
		slot4 = slot0_1.realPos - slot0_1.pos
		slot5, slot6 = nil

		if slot3.x ~= 0 then
			slot5 = "x"
		elseif slot3.y ~= 0 then
			slot5 = "y"
		else
			assert(false)
		end

		slot6 = slot1_0[slot5]
		slot7_1 = true
		slot8_1 = {}

		slot9 = function(slot0)
			local slot1, slot2
			slot1, slot2 = slot0_1.responder:GetCellPassability(slot0)

			if not slot1 then
				if slot2 and isa(slot2, ObjectBreakable) then
					table.insert(slot8_1, slot2)
				else
					slot7_1 = false
				end
			end
		end

		if slot4[slot5] * (slot4[slot5] + slot3[slot5]) <= 0 then
			slot10 = NewPos(slot0_1.pos.x, slot0_1.pos.y)
			slot10[slot5] = slot10[slot5] + (slot3[slot5] < 0 and -1 or 1)

			slot9(slot10)

			if slot7_1 and slot4[slot6] ~= 0 then
				slot10[slot6] = slot10[slot6] + (slot4[slot6] < 0 and -1 or 1)

				slot9(slot10)
			end
		end

		if slot7_1 then
			for slot13, slot14 in ipairs(slot8_1) do
				slot0_1:Calling("break", {}, slot14)
			end

			slot0_1.skillDis = slot0_1.skillDis - math.abs(slot3[slot5])
		end

		if not slot7_1 or slot0_1.skillDis <= 0 then
			slot3[slot5] = -slot4[slot5]
			slot0_1.skillDis = 0

			slot0_1:PlayAnim("Attack3_" .. slot0_1.assaultMark)
		end

		slot0_1:MoveUpdate(slot3)
		slot0_1:TimeTrigger(slot1)

		return
	end

	slot0_0.super.TimeUpdate(slot0_1, slot1)
end

slot2 = {
	["0_1"] = "S",
	["0_-1"] = "N",
	["-1_0"] = "W",
	["1_0"] = "E"
}
slot3_0 = {
	S = {
		0,
		1
	},
	E = {
		1,
		0
	},
	N = {
		0,
		-1
	},
	W = {
		-1,
		0
	}
}

slot0_0.TimeTrigger = function(slot0, slot1)
	local slot2
	slot0_0.super.TimeTrigger(slot0, slot1)

	slot0.skillCD = slot0.skillCD - slot1

	if not slot0.lock and slot0.skillCD <= 0 and slot0.responder:SearchRyza(slot0, slot0.search) then
		slot2 = slot0.responder.reactorRyza.pos

		if (slot0.pos.x - slot2.x) * (slot0.pos.y - slot2.y) == 0 then
			slot0.skillCD = 10
			slot0.skillDis = slot0.SkillDistance
			slot0.assaultMark = string.split(slot0.status, "_")[2]
			slot0.dir = NewPos(unpack(slot3_0[slot0.assaultMark]))

			slot0:PlayAnim("Attack1_" .. slot0.assaultMark)
		end
	end
end

return slot0_0
