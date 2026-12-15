local slot0_0
slot0_0 = class("CourtYardShipAnimatorAgent", import(".CourtYardAgent"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.name = nil
end

slot0_0.State2AnimationName = function(slot0, slot1)
	if slot1 == CourtYardShip.STATE_IDLE or slot1 == CourtYardShip.STATE_STOP then
		return "stand2"
	elseif slot1 == CourtYardShip.STATE_MOVE then
		return "walk"
	elseif slot1 == CourtYardShip.STATE_DRAG then
		return "tuozhuai2"
	elseif slot1 == CourtYardShip.STATE_TOUCH then
		return "touch"
	elseif slot1 == CourtYardShip.STATE_GETAWARD then
		return "motou"
	elseif slot1 == CourtYardShip.STATE_INTERACT then
		-- Nothing
	end
end

slot0_0.SetState = function(slot0_1, slot1_1)
	local slot2
	slot0_1:RemoveAnimFinishTimer()

	slot2 = slot0_1:State2AnimationName(slot1_1)

	if not slot2 or slot0_1.name == slot2 then
		return
	end

	slot0_1:PlayAction(slot2, function ()
		slot0_1:OnAnimtionFinish(slot1_1)
	end)
end

slot0_0.PlayInteractioAnim = function(slot0_1, slot1)
	slot0_1:PlayAction(slot1, function ()
		slot0_1:OnAnimtionFinish(CourtYardShip.STATE_INTERACT)
	end)
	slot0_1:CheckMissTagAction(slot1)
end

slot0_0.PlayAction = function(slot0_1, slot1, slot2_1)
	slot0_1:RemoveAnimFinishTimer()
	slot0_1.spineAnimUI:SetActionCallBack(nil)
	slot0_1.spineAnimUI:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.spineAnimUI:SetActionCallBack(nil)
			slot2_1()
		end
	end)
	slot0_1._role:SetAction(slot1)

	slot0_1.name = slot1
end

slot0_0.CheckMissTagAction = function(slot0, slot1_1)
	local slot3, slot4
	slot3 = pg.furniture_specail_action[slot0.data:GetInterActionData():GetOwner().configId]

	if slot3 then
		slot4 = _.detect(slot3.actions, function (slot0)
			return slot0[1] == slot1_1
		end)

		if slot4 then
			slot0:AddAnimFinishTimer(slot4[2])
		end
	end
end

slot0_0.AddAnimFinishTimer = function(slot0_1, slot1)
	slot0_1.animFinishTimer = Timer.New(function ()
		slot0_1.animFinishTimer:Stop()

		slot0_1.animFinishTimer = nil

		slot0_1:OnAnimtionFinish(CourtYardShip.STATE_INTERACT)
	end, slot1, 1)

	slot0_1.animFinishTimer:Start()
end

slot0_0.RemoveAnimFinishTimer = function(slot0)
	if slot0.animFinishTimer then
		slot0.animFinishTimer:Stop()

		slot0.animFinishTimer = nil
	end
end

slot0_0.Dispose = function(slot0)
	slot0:RemoveAnimFinishTimer()
	slot0_0.super.Dispose(slot0)
	slot0.spineAnimUI:SetActionCallBack(nil)
end

return slot0_0
