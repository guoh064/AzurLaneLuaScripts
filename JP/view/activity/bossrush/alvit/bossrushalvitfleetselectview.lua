local slot0_0
slot0_0 = class("BossRushAlvitFleetSelectView", import("view.activity.BossRush.BossRushFleetSelectView"))

slot0_0.GetTextColor = function(slot0)
	return Color.NewHex("1C231F"), Color.NewHex("979A98")
end

slot0_0.getUIName = function(slot0)
	return "BossRushAlvitFleetSelectUI"
end

slot0_0.tempCache = function(slot0)
	return true
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3
	slot0_0.super.didEnter(slot0_1)

	slot2 = slot0_1._tf

	removeOnButton(slot2:Find("BG"))

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("BG/close"), function ()
		slot0_1:onCancelHard()
	end, SFX_CANCEL)

	slot1 = slot0_1._tf
	slot0_1.anim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1.anim
	slot0_1.animEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animEvent

	slot1:SetEndEvent(function ()
		slot0_0.super.onCancelHard(slot0_1)
	end)
end

slot0_0.onCancelHard = function(slot0)
	slot0.anim:Play("anim_kinder_fleetselect_out")
end

return slot0_0
