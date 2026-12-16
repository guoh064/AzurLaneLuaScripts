local slot0_0
slot0_0 = class("CarRacingGameItem")
slot0_0.State = {
	hit = 2,
	normal = 1
}

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3)
	slot0_1.id = slot1
	slot0_1.config = CarRacingGameConst.OBSTACLE_CONFIG[slot1]
	slot0_1.stopTime = slot0_1.config.obstacle_car_stop
	slot0_1.tf = tf(instantiate(go(slot2:GetItemTpl(slot1))))
	slot0_1.spine = slot0_1.tf:Find("spine")
	slot0_1._onClick = slot3

	onButton(nil, slot0_1.spine, function ()
		if not slot0_1._disposed and slot0_1.state == slot0_0.State.normal and slot0_1._onClick then
			slot0_1:_onClick()
		end
	end, SFX_CONFIRM)
	slot0_1:SetState(slot0_0.State.normal)
	setActive(slot0_1.tf, true)
end

slot0_0.getConfig = function(slot0, slot1)
	return slot0.config[slot1]
end

slot0_0.SetParent = function(slot0, slot1)
	setParent(slot0.tf, slot1)
end

slot0_0.SetPosition = function(slot0, slot1)
	slot0.pos = slot1

	setAnchoredPosition(slot0.tf, {
		y = 0,
		x = slot1
	})
end

slot0_0.SetState = function(slot0, slot1)
	slot0.state = slot1
end

slot0_0.GetState = function(slot0)
	return slot0.state
end

slot0_0.GetID = function(slot0)
	return slot0.id
end

slot0_0.GetPosition = function(slot0)
	return slot0.tf.anchoredPosition
end

slot0_0.GetDistance = function(slot0)
	return slot0.pos
end

slot0_0.GetStopTime = function(slot0)
	return slot0.stopTime
end

slot0_0.GetCarHitAction = function(slot0)
	return slot0.config.obstacle_car_action or "pia"
end

slot0_0.Dispose = function(slot0)
	if slot0._disposed then
		return
	end

	slot0._disposed = true
	slot0._onClick = nil

	removeOnButton(slot0.tf)
	destroy(slot0.tf)
end

return slot0_0
