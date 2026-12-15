local slot0, slot1_0, slot2_0
slot0 = class("FuShunPowerSpeedScript", import("..RectBaseScript"))
slot1_0 = {
	400,
	450
}
slot2_0 = 20

slot0.onInit = function(slot0)
	slot0._loop = false
	slot0._active = false
	slot0._weight = 4
	slot0._overrideAble = false
	slot0._lastActive = false
	slot0._scriptTime = 10
	slot0._name = "FuShunPowerSpeedScript"
end

slot0.onStep = function(slot0)
	local slot1, slot2
	if slot0._active then
		slot1 = slot0._collisionInfo:getVelocity()
		slot2 = slot0._collisionInfo:getPos()

		if slot1_0[2] <= slot2.y then
			slot1.y = -10
		elseif slot2.y <= slot1_0[1] then
			slot1.y = 10
		else
			slot1.y = 0
			slot1.x = slot2_0

			if not slot0.powerFlag then
				slot0._event:emit(Fushun3GameEvent.script_power_event)

				slot0.powerFlag = true
			end
		end

		slot0._collisionInfo:setVelocity(slot1)
	else
		slot0.powerFlag = false

		if slot0._collisionInfo.script == slot0 then
			slot0._collisionInfo:removeScript()
		end
	end

	slot0._lastActive = slot0._active
end

slot0.onLateStep = function(slot0)
end

slot0.onTrigger = function(slot0)
end

return slot0
