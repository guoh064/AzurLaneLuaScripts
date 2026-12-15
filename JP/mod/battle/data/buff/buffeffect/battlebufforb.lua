local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleBuffOrb", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffOrb = slot1_0
slot1_0.__name = "BattleBuffOrb"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._tempData.arg_list
	slot0._buffID = slot3.buff_id
	slot0._rant = slot3.rant or 10000
	slot0._level = slot3.level or 1
	slot0._buffLevel = slot3.buff_level or 1
	slot0._type = slot3.type
end

slot1_0.onTrigger = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot3._bullet

	if slot0._type and slot4:GetTemplate().type ~= slot0._type then
		return
	end

	slot0:attachOrb(slot4)
	slot1_0.super.onTrigger(slot0, slot1, slot2, slot3)
end

slot1_0.attachOrb = function(slot0, slot1)
	slot1:AppendAttachBuff({
		buff_id = slot0._buffID,
		rant = slot0._rant,
		level = slot0._level,
		buff_level = slot0._buffLevel,
		group_level = slot0._level
	})
end
