slot0 = class("DreamlandSpinePlayer")

slot0.Ctor = function(slot0)
	slot0.holdSpinePlayRecorder = {}
	slot0.effects = {}
	slot0.requestDic = {}
	slot0.timers = {}
	slot0.isPlayEffect = {}
end

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Play = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot0.root = slot1
	slot0.spineAnimUIList = slot3
	slot5 = slot3[slot2.name]

	if slot4.type == DreamlandData.EXPLORE_TYPE_HOLD then
		slot6 = slot0.holdSpinePlayRecorder[slot2.name]

		slot0:PlayInterActionAnimHold(slot4.sub_type, slot5, slot6, slot2)

		slot0.holdSpinePlayRecorder[slot2.name] = not defaultValue(slot6, false)
	else
		slot0:PlayInterActionAnimOnce(slot4.sub_type, slot5, slot2)
	end
end

slot0.PlayInterActionAnimHold = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7
	slot5 = slot1[1]

	if slot3 then
		slot6 = DreamlandUtil.GetSpineNormalAction(slot5)

		slot2:SetAction(slot6, 0)

		if slot5 == DreamlandData.EXPLORE_SUBTYPE_EFFECT then
			slot0:RemoveEffect(slot1[2])
		end

		if slot5 == DreamlandData.EXPLORE_SUBTYPE_UNION then
			slot7 = slot0.spineAnimUIList[slot1[2]]

			if slot7 then
				slot7:SetAction(slot6, 0)
			end
		end
	elseif slot5 == DreamlandData.EXPLORE_SUBTYPE_3SEC then
		slot0:PlayAction(slot2, "action", "normal2")
	elseif slot5 == DreamlandData.EXPLORE_SUBTYPE_EFFECT then
		slot0:PlayerEffect(-1, slot1[2])
	else
		slot6 = DreamlandUtil.GetSpineInterAction(slot5)

		slot2:SetAction(slot6, 0)

		if slot5 == DreamlandData.EXPLORE_SUBTYPE_UNION then
			slot7 = slot0.spineAnimUIList[slot1[2]]

			if slot7 then
				slot7:SetAction(slot6, 0)
			end
		end
	end
end

slot0.PlayInterActionAnimOnce = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = slot1[1]

	if slot4 == DreamlandData.EXPLORE_SUBTYPE_EFFECT then
		slot0:PlayerEffect(slot1[3], slot1[2])
	else
		slot5 = DreamlandUtil.GetSpineInterAction(slot4)
		slot6 = DreamlandUtil.GetSpineNormalAction(slot4)

		slot0:PlayAction(slot2, slot5, slot6)

		if slot4 == DreamlandData.EXPLORE_SUBTYPE_UNION then
			slot7 = slot0.spineAnimUIList[slot1[2]]

			if slot7 then
				slot0:PlayAction(slot7, slot5, slot6)
			end
		end
	end
end

slot0.PlayerEffect = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	if slot0_1.isPlayEffect[slot2_1] then
		return
	end

	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()
	slot0_1:RemoveEffect(slot2_1)

	slot4 = slot0_1:GetLoader()
	slot0_1.requestDic[slot2_1] = slot4:GetPrefab("ui/" .. slot2_1, "", true, function (slot0)
		slot0_1.effects[slot2_1] = slot0

		setParent(slot0, slot0_1.root)
		setActive(slot0, true)
		pg.UIMgr.GetInstance():LoadingOff()
	end)

	if slot1 > 0 then
		slot0_1:AddTimer(slot2_1, slot1)
	end
end

slot0.AddTimer = function(slot0_1, slot1_1, slot2)
	slot0_1.isPlayEffect[slot1_1] = true
	slot0_1.timers[slot1_1] = Timer.New(function ()
		slot0_1:RemoveEffect(slot1_1)

		slot0_1.isPlayEffect[slot1_1] = false
	end, slot2, 1)

	slot0_1.timers[slot1_1]:Start()
end

slot0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0.RemoveEffect = function(slot0, slot1)
	slot0:RemoveTimer()

	if slot0.effects[slot1] then
		setActive(slot0.effects[slot1], false)

		slot0.effects[slot1] = nil
	end

	if slot0.requestDic[slot1] then
		slot0:GetLoader():CancelRequest(slot0.requestDic[slot1])

		slot0.requestDic[slot1] = nil
	end
end

slot0.PlayAction = function(slot0, slot1_1, slot2, slot3_1, slot4_1)
	slot1_1:SetActionCallBack(nil)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot1_1:SetActionCallBack(nil)
			slot1_1:SetAction(slot3_1, 0)

			if slot4_1 then
				slot4_1()
			end
		end
	end)
	slot1_1:SetAction(slot2, 0)
end

slot0.ClearEffects = function(slot0)
	for slot4, slot5 in pairs(slot0.effects) do
		slot0:RemoveEffect(slot4)
	end
end

slot0.Clear = function(slot0)
	slot0.holdSpinePlayRecorder = {}

	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}

	for slot4, slot5 in pairs(slot0.requestDic) do
		slot0:GetLoader():CancelRequest(slot5)
	end

	slot0.effects = {}
	slot0.isPlayEffect = {}
end

slot0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0
