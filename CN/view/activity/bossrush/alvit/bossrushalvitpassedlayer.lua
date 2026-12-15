local slot0_0
slot0_0 = class("BossRushAlvitPassedLayer", import("view.activity.BossRush.BossRushPassedCombatLoadLayer"))
slot0_0.GROW_TIME = 0.55

slot0_0.getUIName = function(slot0)
	return "BossRushAlvitPassedUI"
end

slot0_0.didEnter = function(slot0)
	local slot1, slot2_1
	slot0_0.super.didEnter(slot0)

	slot1 = slot0._tf
	slot1 = slot1:Find("Image")
	slot2_1 = math.random(1, slot1.childCount)

	eachChild(slot1, function (slot0)
		setActive(slot0, tonumber(slot0.name) == slot2_1)
	end)
end

return slot0_0
