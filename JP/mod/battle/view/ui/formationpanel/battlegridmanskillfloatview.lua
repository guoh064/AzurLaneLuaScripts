local slot0, slot2, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConfig
slot0.Battle.BattleGridmanSkillFloatView = class("BattleGridmanSkillFloatView")
slot0.Battle.BattleGridmanSkillFloatView.__name = "BattleGridmanSkillFloatView"
slot2 = slot0.Battle.BattleGridmanSkillFloatView

slot2.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)

	slot0:init()
end

slot2.init = function(slot0_1)
	local slot1
	slot0_1._fusion = {
		[slot1_0.FRIENDLY_CODE] = slot0_1._tf:Find("fusion_1"),
		[slot1_0.FOE_CODE] = slot0_1._tf:Find("fusion_-1")
	}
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

	slot0_1._resource = slot0_1._tf:Find("res")
end

slot2.DoSkillFloat = function(slot0, slot1, slot2)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = nil
	slot4 = slot0._skillList[slot2]

	for slot8 = 1, 3 do
		if slot4[slot8].idle then
			slot3_1 = slot4[slot8]

			break
		end
	end

	if not slot3_1 then
		return
	end

	slot3_1.idle = false
	slot5_1 = slot3_1.tf
	slot6 = slot5_1:Find("anima")

	setImageSprite(slot6, slot0._resource:Find(slot1):GetComponent(typeof(Image)).sprite, true)
	setActive(slot5_1, true)
	slot6:GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		slot3_1.idle = true

		setActive(slot5_1, false)
	end)
end

slot2.DoFusionFloat = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot0._fusion[slot1]

	setActive(slot2_1, true)
	slot2_1:Find("anima"):GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		setActive(slot2_1, false)
	end)
end

slot2.Dispose = function(slot0)
end
