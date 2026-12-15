local slot0_0
slot0_0 = class("CourtYardFurnitureAnimatorAgent", import(".CourtYardAgent"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.maskSpineAnimUIs = {}

	for slot5, slot6 in pairs(slot0.masks) do
		table.insert(slot0.maskSpineAnimUIs, GetOrAddComponent(slot6:Find("spine"), typeof(SpineAnimUI)))
	end

	slot0.spineTF = slot0._tf:Find("spine_icon")
	slot0.spineAnimUI = GetOrAddComponent(slot0.spineTF:Find("spine"), typeof(SpineAnimUI))

	slot0:SetState(CourtYardFurniture.STATE_IDLE)
end

slot0_0.State2Action = function(slot0, slot1)
	if slot1 == CourtYardFurniture.STATE_IDLE then
		return slot0.data:GetFirstSlot():GetSpineDefaultAction(), true
	elseif slot1 == CourtYardFurniture.STATE_TOUCH then
		return slot0.data:GetTouchAction()
	elseif slot1 == CourtYardFurniture.STATE_TOUCH_PREPARE then
		return slot0.data:GetTouchPrepareAction()
	elseif slot1 == CourtYardFurniture.STATE_PLAY_MUSIC then
		return slot0.data:GetMusicData().action, true
	end
end

slot0_0.SetState = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2, slot3 = slot0_1:State2Action(slot1_1)

	if not slot2 or slot2 == "" then
		return
	end

	slot0_1:_PlayAction(slot2, slot3, function ()
		slot0_1:OnAnimtionFinish(slot1_1)
	end)

	if slot1_1 == CourtYardFurniture.STATE_IDLE then
		for slot7, slot8 in ipairs(slot0_1.maskSpineAnimUIs) do
			slot8:SetAction(slot2, 0)
		end
	end
end

slot0_0.GetNormalAnimationName = function(slot0)
	return slot0:State2Action(CourtYardFurniture.STATE_IDLE)
end

slot0_0.RestartAnimation = function(slot0, slot1)
	slot0.spineAnimUI:SetAction(slot1, 0)
end

slot0_0._PlayAction = function(slot0_1, slot1, slot2, slot3_1)
	slot0_1.spineAnimUI:SetActionCallBack(not slot2 and function (slot0)
		if slot0 == "finish" then
			slot0_1.spineAnimUI:SetActionCallBack(nil)
			slot3_1()
		end
	end or nil)
	slot0_1.spineAnimUI:SetAction(slot1, 0)
end

slot0_0.PlayInteractioAnim = function(slot0_1, slot1_1)
	parallelAsync({
		function (slot0)
			slot0_1:PlayMaskAction(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:_PlayAction(slot1_1, false, slot0)
		end
	}, function ()
		slot0_1:OnAnimtionFinish(CourtYardFurniture.STATE_INTERACT)
	end)
end

slot0_0.PlayMaskAction = function(slot0, slot1_1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot0.maskSpineAnimUIs) do
		table.insert(slot3, function (slot0_2)
			slot8_1:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot8_1:SetActionCallBack(nil)
					slot0_2()
				end
			end)
			slot8_1:SetAction(slot1_1, 0)
		end)
	end

	parallelAsync(slot3, slot2)
end

slot0_0.Dispose = function(slot0)
	slot0.spineAnimUI:SetActionCallBack(nil)
	Object.Destroy(slot0.spineAnimUI)

	slot0.spineAnimUI = nil

	Object.Destroy(slot0.spineTF.gameObject)

	slot0.spineTF = nil

	for slot4, slot5 in ipairs(slot0.maskSpineAnimUIs) do
		slot5:SetActionCallBack(nil)
		Object.Destroy(slot5)
	end

	slot0.maskSpineAnimUIs = nil

	slot0_0.super.Dispose()
end

return slot0_0
