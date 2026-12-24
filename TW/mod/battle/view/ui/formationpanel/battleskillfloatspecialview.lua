local slot2, slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot0_0.Battle.BattleSkillFloatSpecialView = class("BattleSkillFloatSpecialView")
slot0_0.Battle.BattleSkillFloatSpecialView.__name = "BattleSkillFloatSpecialView"
slot2 = slot0_0.Battle.BattleSkillFloatSpecialView

slot2.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)

	slot0:init()
end

slot2.init = function(slot0_1)
	local slot1
	slot0_1._skillList = {}

	slot1 = function(slot0)
		slot0_1._skillList[slot0] = {}

		for slot4 = 1, 3 do
			table.insert(slot0_1._skillList[slot0], {
				idle = true,
				tf = slot0_1._tf:Find("skill_" .. slot4 * slot0)
			})
		end
	end

	slot1(slot1_0.FRIENDLY_CODE)
	slot1(slot1_0.FOE_CODE)
end

slot2.DoSkillFloat = function(slot0, slot1, slot2)
	local slot3, slot8, slot9, slot10, slot11, slot12, slot4_1, slot5_1, slot6_1
	slot3 = slot0._skillList[slot2]
	slot8 = slot2

	assert(slot3, "Invalid IFF for BattleSkillFloatSpecial: " .. tostring(slot8))

	slot4_1 = nil

	for slot8 = 1, 3 do
		if slot3[slot8].idle then
			slot4_1 = slot3[slot8]

			break
		end
	end

	if not slot4_1 then
		return
	end

	slot4_1.idle = false
	slot5_1 = slot0_0.Battle.BattleResourceManager.GetInstance()
	slot6_1 = slot5_1:InstSkillFloatSpecialUI(slot1)
	slot8 = tf(slot6_1):Find("anima")

	assert(slot8, "BattleSkillFloatSpecial prefab is missing anima: " .. slot1)
	setParent(slot6_1, slot4_1.tf, false)

	slot6_1.transform.localPosition = Vector3.zero
	slot9 = slot2 < 0 and -1 or 1
	slot10 = slot6_1.transform.localScale
	slot6_1.transform.localScale = Vector3(slot9, slot10.y, slot10.z)
	slot11 = slot8.localScale
	slot8.localScale = Vector3(slot9, slot11.y, slot11.z)
	slot12 = slot8:GetComponent(typeof(DftAniEvent))

	assert(slot12, "BattleSkillFloatSpecial anima is missing DftAniEvent: " .. slot1)
	slot12:SetEndEvent(function ()
		slot4_1.idle = true

		slot5_1:DestroyOb(slot6_1)
	end)
end

slot2.Dispose = function(slot0)
	slot0._skillList = nil
	slot0._tf = nil
	slot0._go = nil
end
