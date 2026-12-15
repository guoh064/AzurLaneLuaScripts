slot0 = class("WSMapObject", import("...BaseEntity"))
slot0.Fields = {
	modelType = "number",
	modelAction = "string",
	modelResPath = "string",
	modelParent = "userdata",
	modelActionTimer = "table",
	modelAngles = "table",
	modelScale = "table",
	model = "userdata",
	modelComps = "table",
	modelResAsync = "boolean",
	modelResName = "string"
}

slot0.GetModelAngles = function(slot0)
	return slot0.modelAngles and slot0.modelAngles:Clone() or Vector3.zero
end

slot0.UpdateModelAngles = function(slot0, slot1)
	if slot0.modelAngles ~= slot1 then
		slot0.modelAngles = slot1

		slot0:FlushModelAngles()
	end
end

slot0.FlushModelAngles = function(slot0)
	if slot0.model and slot0.modelAngles then
		slot0.model.localEulerAngles = slot0.modelAngles
	end
end

slot0.GetModelScale = function(slot0)
	return slot0.modelScale and slot0.modelScale:Clone() or Vector3.one
end

slot0.UpdateModelScale = function(slot0, slot1)
	if slot0.modelScale ~= slot1 then
		slot0.modelScale = slot1

		slot0:FlushModelScale()
	end
end

slot0.GetModelAction = function(slot0)
	return slot0.modelAction
end

slot0.FlushModelScale = function(slot0)
	if slot0.model and slot0.modelScale then
		slot0.model.localScale = slot0.modelScale
	end
end

slot0.UpdateModelAction = function(slot0, slot1)
	if slot0.modelAction ~= slot1 then
		slot0.modelAction = slot1

		slot0:FlushModelAction()
	end
end

slot0.FlushModelAction = function(slot0)
	local slot1, slot2
	if slot0.model and slot0.modelAction then
		if slot0.modelType == WorldConst.ModelSpine then
			slot1 = slot0.modelComps
			slot1 = slot1 and slot0.modelComps[1]

			if slot1 then
				slot1:SetAction(slot0.modelAction, 0)
			end
		elseif slot0.modelType == WorldConst.ModelPrefab then
			slot1 = slot0.modelComps
			slot1 = slot1 and slot0.modelComps[1]

			if slot1 then
				slot2 = Animator.StringToHash(slot0.modelAction)

				if slot1:HasState(0, slot2) then
					slot1:Play(slot2)
				end
			end
		end
	end
end

slot0.PlayModelAction = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	assert(slot1_1)

	slot4 = {}

	if slot0_1.model then
		if slot0_1.modelType == WorldConst.ModelSpine then
			local slot5_1
			slot5_1 = slot0_1.modelComps[1]

			if slot5_1 and isa(slot5_1, SpineAnimChar) and slot5_1:GetModel().transform.gameObject.activeInHierarchy then
				table.insert(slot4, function (slot0_2)
					local slot1
					slot5_1:SetAction(slot1_1, 0)

					if slot2_1 then
						slot0_1:NewActionTimer(slot2_1, slot0_2)
					else
						slot1 = slot5_1

						slot1:SetActionCallBack(function (slot0)
							if slot0 == "finish" then
								slot5_1:SetActionCallBack(nil)
								slot0_2()
							end
						end)
					end
				end)
			elseif slot5_1 and isa(slot5_1, SpineRole) and slot5_1:GetRootModel().transform.gameObject.activeInHierarchy then
				table.insert(slot4, function (slot0_2)
					local slot1
					slot5_1:SetAction(slot1_1, 0)

					if slot2_1 then
						slot0_1:NewActionTimer(slot2_1, slot0_2)
					else
						slot1 = slot5_1

						slot1:SetActionCallBack(function (slot0)
							if slot0 == "finish" then
								slot5_1:SetActionCallBack(nil)
								slot0_2()
							end
						end)
					end
				end)
			elseif slot5_1 and slot5_1.transform.gameObject.activeInHierarchy then
				table.insert(slot4, function (slot0_2)
					local slot1
					slot5_1:SetAction(slot1_1, 0)

					if slot2_1 then
						slot0_1:NewActionTimer(slot2_1, slot0_2)
					else
						slot1 = slot5_1

						slot1:SetActionCallBack(function (slot0)
							if slot0 == "finish" then
								slot5_1:SetActionCallBack(nil)
								slot0_2()
							end
						end)
					end
				end)
			end
		elseif slot0_1.modelType == WorldConst.ModelPrefab then
			local slot5_1_1
			slot5_1_1 = slot0_1.modelComps
			slot5_1_1 = slot5_1_1 and slot0_1.modelComps[1]

			if slot5_1_1 and slot5_1_1.transform.gameObject.activeInHierarchy then
				local slot6_1
				slot6_1 = Animator.StringToHash(slot1_1)

				if slot5_1_1:HasState(0, slot6_1) then
					table.insert(slot4, function (slot0_2)
						slot5_1_1:Play(slot6_1)

						if slot2_1 then
							slot0_1:NewActionTimer(slot2_1, slot0_2)
						else
							local slot1_2
							slot1_2 = slot0_1.modelComps[2]

							slot1_2:SetEndEvent(function ()
								slot1_2:SetEndEvent(nil)
								slot0_2()
							end)
						end
					end)
				end
			end
		end
	end

	seriesAsync(slot4, slot3)
end

slot0.LoadModel = function(slot0_1, slot1, slot2, slot3, slot4, slot5_1)
	local slot6
	if slot0_1.modelType ~= slot1 or slot0_1.modelResPath ~= slot2 or slot0_1.modelResName ~= slot3 then
		slot0_1:UnloadModel()

		slot0_1.model = createNewGameObject("model")
		slot0_1.modelType = slot1
		slot0_1.modelResPath = slot2
		slot0_1.modelResName = slot3
		slot0_1.modelResAsync = defaultValue(slot4, true)
		slot6 = {}

		if slot0_1.modelType == WorldConst.ModelSpine then
			slot0_1.modelAction = slot0_1.modelAction or WorldConst.ActionIdle

			table.insert(slot6, function (slot0)
				slot0_1:LoadSpine(slot0)
			end)
		elseif slot0_1.modelType == WorldConst.ModelPrefab then
			slot0_1.modelAction = slot0_1.modelAction or "idle"

			table.insert(slot6, function (slot0)
				slot0_1:LoadPrefab(slot0)
			end)
		else
			assert("invalid model type: " .. slot1)
		end

		seriesAsync(slot6, function ()
			if slot0_1.modelScale == nil then
				slot0_1.modelScale = slot0_1.model.localScale
			else
				slot0_1:FlushModelScale()
			end

			if slot0_1.modelAngles == nil then
				slot0_1.modelAngles = slot0_1.model.localEulerAngles
			else
				slot0_1:FlushModelAngles()
			end

			slot0_1:FlushModelAction()

			if slot5_1 then
				slot5_1()
			end
		end)
	end
end

slot0.UnloadModel = function(slot0)
	slot0:DisposeActionTimer()

	if slot0.model then
		if slot0.model.childCount > 0 then
			if slot0.modelType == WorldConst.ModelSpine then
				slot0:UnloadSpine()
			elseif slot0.modelType == WorldConst.ModelPrefab then
				slot0:UnloadPrefab()
			end
		end

		Destroy(slot0.model)
	end

	slot0.model = nil
	slot0.modelComps = nil
	slot0.modelType = nil
	slot0.modelResPath = nil
	slot0.modelResName = nil
	slot0.modelResAsync = nil
end

slot0.LoadSpine = function(slot0_1, slot1_1)
	local slot2_1, slot4_1
	slot2_1 = slot0_1.modelResPath
	slot4_1 = SpineAnimChar.New()

	slot4_1:SetPaint(slot2_1)
	slot4_1:Load(slot0_1.modelResAsync, function (slot0)
		if slot0_1.modelType ~= WorldConst.ModelSpine or slot0_1.modelResPath ~= slot2_1 then
			slot0:Dispose()

			slot4_1 = nil

			return
		end

		slot0:GetSkeletonGraphic().raycastTarget = false

		slot0:SetAnchoredPosition3D(Vector3.zero)
		slot0:SetLocalScale(Vector3.one)
		slot0:SetLayer(Layer.UI)
		slot0:SetParent(slot0_1.model)

		slot0_1.modelComps = {
			slot0
		}

		slot1_1()
	end)
end

slot0.LoadPrefab = function(slot0_1, slot1_1)
	local slot5, slot2_1, slot3_1
	slot2_1 = slot0_1.modelResPath
	slot3_1 = slot0_1.modelResName
	slot5 = PoolMgr.GetInstance()

	slot5:GetPrefab(slot2_1, slot3_1, slot0_1.modelResAsync, function (slot0)
		local slot2, slot3
		if slot0_1.modelType ~= WorldConst.ModelPrefab or slot0_1.modelResPath ~= slot2_1 or slot0_1.modelResName ~= slot3_1 then
			PoolMgr.GetInstance():ReturnPrefab(slot2_1, slot3_1, slot0, true)

			return
		end

		for slot5, slot6 in ipairs(slot0:GetComponentsInChildren(typeof(Image)):ToTable()) do
			slot6.raycastTarget = false
		end

		slot0.transform:SetParent(slot0_1.model, false)

		slot0_1.modelComps = {}
		slot2 = slot0:GetComponentInChildren(typeof(Animator))

		if slot2 then
			slot3 = slot2:GetComponent("DftAniEvent")
			slot0_1.modelComps = {
				slot2,
				slot3
			}
		end

		slot1_1()
	end)
end

slot0.UnloadSpine = function(slot0)
	local slot1
	slot1 = slot0.modelComps[1]

	if slot1 and isa(slot1, SpineAnimChar) then
		slot1:SetActionCallBack(nil)
		slot1:Dispose()
	end
end

slot0.UnloadPrefab = function(slot0)
	local slot1
	slot1 = slot0.modelComps[2]

	if slot1 then
		slot1:SetEndEvent(nil)
	end

	PoolMgr.GetInstance():ReturnPrefab(slot0.modelResPath, slot0.modelResName, slot0.model:GetChild(0).gameObject, true)
end

slot0.NewActionTimer = function(slot0, slot1, slot2)
	slot0:DisposeActionTimer()

	slot0.modelActionTimer = Timer.New(slot2, slot1, 1)

	slot0.modelActionTimer:Start()
end

slot0.DisposeActionTimer = function(slot0)
	if slot0.modelActionTimer then
		slot0.modelActionTimer:Stop()

		slot0.modelActionTimer = nil
	end
end

return slot0
