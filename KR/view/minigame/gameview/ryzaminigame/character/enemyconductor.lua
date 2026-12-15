local slot0_0, slot1_0
slot0_0 = class("EnemyConductor", import("view.miniGame.gameView.RyzaMiniGame.character.MoveEnemy"))
slot0_0.ConfigShildList = {
	2,
	0,
	0,
	0
}
slot0_0.BlockRange = 1
slot1_0 = {
	"S",
	"E",
	"N",
	"W"
}

slot0_0.InitUI = function(slot0_1, slot1)
	local slot5, slot8
	slot0_1.shieldCount = underscore.to_array(slot0_1.ConfigShildList)
	slot5 = "front/Shield_W"
	slot0_1.rtShieldDic = {
		S = slot0_1.rtScale:Find("front/Shield_S"),
		E = slot0_1.rtScale:Find("front/Shield_E"),
		N = slot0_1.rtScale:Find("back/Shield_N"),
		W = slot0_1.rtScale:Find(slot5)
	}

	for slot5, slot6 in ipairs({
		"front",
		"back"
	}) do
		slot8 = slot0_1.rtScale

		eachChild(slot8:Find(slot6), function (slot0_2)
			local slot1
			slot1 = slot0_2:Find("Image")
			slot1 = slot1:GetComponent(typeof(DftAniEvent))

			slot1:SetEndEvent(function ()
				setActive(slot0_2:Find("Image"), false)
				setActive(slot0_2, false)
				setImageAlpha(slot0_2, 1)
			end)

			slot1 = slot0_2:Find("Protect")
			slot1 = slot1:GetComponent(typeof(DftAniEvent))

			slot1:SetEndEvent(function ()
				setActive(slot0_2:Find("Protect"), false)

				if slot0_1.shieldCount[(table.indexof(slot1_0, string.split(slot0_2.name, "_")[2]) - table.indexof(slot1_0, slot0_1.statusMark) + 4) % 4 + 1] <= 0 then
					setImageAlpha(slot0_2, 0)
					setActive(slot0_2:Find("Image"), true)
				end
			end)
		end)
	end

	slot0_0.super.InitUI(slot0_1, slot1)

	slot0_1.hp = slot1.hp or 2
	slot0_1.hpMax = slot0_1.hp
	slot0_1.speed = slot1.speed or 3
end

slot0_0.InitRegister = function(slot0_1, slot1)
	slot0_0.super.InitRegister(slot0_1, slot1)
	slot0_1:Register("block", function (slot0)
		slot0_1.shieldCount[slot0] = slot0_1.shieldCount[slot0] - 1

		setActive(slot0_1.rtShieldDic[slot1_0[(table.indexof(slot1_0, slot0_1.statusMark) + slot0 + 2) % 4 + 1]]:Find("Protect"), true)
	end, {})
end

slot0_0.CheckBlock = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	if slot0.pos.x == slot1.x and slot0.pos.y == slot1.y then
		return
	elseif slot0.pos.x == slot1.x and math.clamp(slot0.pos.y - slot1.y, -slot2[3], slot2[1]) == slot0.pos.y - slot1.y or slot0.pos.y == slot1.y and math.clamp(slot0.pos.x - slot1.x, -slot2[4], slot2[2]) == slot0.pos.x - slot1.x then
		slot4 = nil

		if slot1.x < slot0.pos.x then
			slot4 = "W"
		elseif slot0.pos.x < slot1.x then
			slot4 = "E"
		elseif slot1.y < slot0.pos.y then
			slot4 = "N"
		elseif slot0.pos.y < slot1.y then
			slot4 = "S"
		else
			assert(false)
		end

		slot5 = (table.indexof(slot1_0, slot4) - table.indexof(slot1_0, slot0.statusMark) + 4) % 4 + 1

		if slot0.shieldCount[slot5] > 0 then
			slot6 = (table.indexof(slot1_0, slot4) + 1) % 4 + 1
			slot2[slot6] = math.max(math.max(math.abs(slot0.pos.x - slot1.x), math.abs(slot0.pos.y - slot1.y)) - slot0.BlockRange, 0)
			slot3[slot6] = {
				slot0,
				slot5
			}
		end
	end
end

slot0_0.PlayAnim = function(slot0, slot1)
	slot0_0.super.PlayAnim(slot0, slot1)

	if slot0.statusMark ~= string.split(slot0.status, "_")[2] then
		slot0.statusMark = string.split(slot0.status, "_")[2]

		slot0:UpdateShieldDisplay()
	end
end

slot0_0.UpdateShieldDisplay = function(slot0)
	local slot1, slot6
	slot1 = table.indexof(slot1_0, slot0.statusMark)

	for slot5 = 0, 3 do
		slot6 = slot0.rtShieldDic[slot1_0[(slot1 - 1 + slot5) % 4 + 1]]

		eachChild(slot6, function (slot0)
			setActive(slot0, false)
		end)
		setImageAlpha(slot6, 1)
		setActive(slot6, slot0.shieldCount[slot5 + 1] > 0)
	end
end

return slot0_0
