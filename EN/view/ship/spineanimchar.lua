local slot0_0, slot1_0
slot0_0 = class("SpineAnimChar")
slot1_0 = "normal"
slot0_0.state_init = 1
slot0_0.state_loading = 2
slot0_0.state_complete = 3
slot0_0.state_dispose = 4

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0, slot1)
	if slot1 then
		slot0.config = pg.ship_skin_template[slot1]
		slot0.prefab = slot0.config.prefab
	end

	slot0.state = slot0_0.state_init
	slot0.normalAction = slot1_0
end

slot0_0.GetCharModel = function(slot0)
	return slot0._model
end

slot0_0.SetName = function(slot0, slot1)
	if slot0:isComplete() then
		slot0._model.name = slot1
	end
end

slot0_0.SetSiblingIndex = function(slot0, slot1)
	if slot0:isComplete() then
		slot0._model.transform:SetSiblingIndex(slot1)
	end
end

slot0_0.SetPaint = function(slot0, slot1)
	slot0.prefab = slot1
end

slot0_0.Load = function(slot0_1, slot1, slot2_1)
	local slot3
	if slot0_1.state == slot0_0.state_init then
		slot0_1.state = slot0_0.state_loading

		if slot0_1.requestChar then
			slot0_1:GetLoader():CancelRequest(slot0_1.requestChar)

			slot0_1.requestChar = nil
		end

		slot3 = slot0_1:GetLoader()
		slot0_1.requestChar = slot3:GetSpineChar(slot0_1.prefab, slot1, function (slot0)
			slot0_1:start(slot0)
			existCall(slot2_1, slot0_1)
		end)
	end
end

slot0_0.SetPivot = function(slot0, slot1)
	if slot0:isComplete() then
		tf(slot0._model).pivot = slot1
	end
end

slot0_0.SetSizeDelta = function(slot0, slot1)
	if slot0:isComplete() then
		tf(slot0._model).sizeDelta = slot1
	end
end

slot0_0.SetParent = function(slot0, slot1, slot2)
	if not slot0:isComplete() then
		slot0.loadedParent = slot1
		slot0.loadedParentFlag = slot2

		return
	end

	SetParent(slot0._model, slot1, slot2 and true or false)
end

slot0_0.SetNormalAction = function(slot0, slot1)
	slot0.normalAction = slot1
end

slot0_0.SetAction = function(slot0, slot1, slot2)
	slot2 = slot2 or 0
	slot0.actionName = slot1
	slot3, slot4 = slot0:getDirectActonName(slot1)

	if not slot0.modelScale then
		slot0.modelScale = tf(slot0._model).localScale
	end

	slot5 = nil

	if slot4 then
		tf(slot0._model).localScale = Vector3(math.abs(slot0.modelScale.x), slot0.modelScale.y, slot0.modelScale.z)
	else
		slot5 = math.sign(slot0.modelScale.x)
		tf(slot0._model).localScale = slot0.modelScale
	end

	slot0._animUI:SetAction(slot3, slot2)
end

slot0_0.SetActionOnce = function(slot0, slot1, slot2, slot3_1, slot4_1)
	slot0:SetActionCallBack(nil)
	slot0:SetActionCallBack(function (slot0)
		if slot0 == "action" then
			if slot3_1 then
				slot3_1()
			end
		elseif slot0 == "finish" and slot4_1 then
			slot4_1()
		end
	end)
	slot0:SetAction(slot1, slot2)
end

slot0_0.SetActionCallBack = function(slot0, slot1)
	slot0._animUI:SetActionCallBack(slot1)
end

slot0_0.GetLocalScale = function(slot0)
	if slot0:isComplete() then
		return tf(slot0._model).localScale
	end
end

slot0_0.SetLocalScale = function(slot0, slot1)
	if slot0:isComplete() then
		slot0.direct = math.sign(slot1.x)
		tf(slot0._model).localScale = slot1
		slot0.modelScale = slot1

		slot0:updateCharDirect()
	end
end

slot0_0.SetLocalPosition = function(slot0, slot1)
	if slot0:isComplete() then
		tf(slot0._model).localPosition = slot1
	end
end

slot0_0.SetAnchoredPosition = function(slot0, slot1)
	if slot0:isComplete() then
		tf(slot0._model).anchoredPosition = slot1
	end
end

slot0_0.GetAnchoredPosition = function(slot0)
	if slot0:isComplete() then
		return tf(slot0._model).anchoredPosition
	end
end

slot0_0.SetLayer = function(slot0, slot1)
	if slot0:isComplete() then
		pg.ViewUtils.SetLayer(tf(slot0._model), slot1)
	end
end

slot0_0.SetAnchoredPosition3D = function(slot0, slot1)
	if slot0:isComplete() then
		tf(slot0._model).anchoredPosition3D = slot1
	end
end

slot0_0.GetPauseStatue = function(slot0)
	if slot0._animUI then
		return slot0._animUI.Pause
	end

	return nil
end

slot0_0.GetSkeletonGraphic = function(slot0)
	return slot0._skeletonGraphic
end

slot0_0.GetAnimationState = function(slot0)
	if slot0._animUI then
		return slot0._animUI:GetAnimationState()
	end

	return nil
end

slot0_0.GetModel = function(slot0)
	return slot0._model
end

slot0_0.Resume = function(slot0)
	if slot0._animUI then
		return slot0._animUI:Resume()
	end
end

slot0_0.Pause = function(slot0)
	if slot0._animUI then
		return slot0._animUI:Pause()
	end
end

slot0_0.Dispose = function(slot0)
	if slot0.state == slot0_0.state_complete then
		slot0:SetActionCallBack(nil)
	end

	if slot0._model then
		slot0:SetLocalScale(Vector3.one)
	end

	if slot0.requestChar then
		slot0:GetLoader():CancelRequest(slot0.requestChar)

		slot0.requestChar = nil
	end

	slot0._animUI = nil
	slot0.prefab = nil
	slot0._model = nil
	slot0.state = slot0_0.state_dispose
	slot0.parent = nil
end

slot0_0.start = function(slot0, slot1)
	local slot2, slot3
	slot0.state = slot0_0.state_complete
	slot0._model = slot1
	slot0._animUI = slot1:GetComponent(typeof(SpineAnimUI))
	slot0._skeletonGraphic = slot1:GetComponent("SkeletonGraphic")
	slot0._skeletonAnimation = slot1:GetComponent("SkeletonAnimation")

	if slot0.loadedParent then
		slot2 = slot0.loadedParent
		slot3 = slot0.loadedParentFlag
		slot0.loadedParent = nil
		slot0.loadedParentFlag = nil

		slot0:SetParent(slot2, slot3)
	end

	if slot0.loadedScale then
		slot2 = slot0.loadedScale
		slot0.loadedScale = nil

		slot0:SetLocalScale(slot2)
	end

	if slot0.loadedPosition then
		slot2 = slot0.loadedPosition
		slot0.loadedPosition = nil

		slot0:SetLocalPosition(slot2)
	end
end

slot0_0.updateCharDirect = function(slot0)
	if slot0.normalAction == slot0.actionName then
		slot0:SetAction(slot0.actionName, 0, -1)
	end
end

slot0_0.GetActionName = function(slot0)
	return slot0.actionName
end

slot0_0.getDirectActonName = function(slot0, slot1)
	local slot3
	if not slot0.direct then
		slot0.direct = math.sign(tf(slot0._model).localScale.x)
	end

	slot3 = slot1 .. (slot0.direct == 1 and "_R" or "_L")

	if slot0._skeletonGraphic.SkeletonData:FindAnimation(slot3) then
		return slot3, true
	end

	return slot1, false
end

slot0_0.isComplete = function(slot0)
	return slot0.state == slot0_0.state_complete
end

slot0_0.isDispose = function(slot0)
	return slot0.state == slot0_0.state_dispose
end

return slot0_0
