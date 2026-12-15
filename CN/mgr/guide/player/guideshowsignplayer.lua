local slot0_0
slot0_0 = class("GuideShowSignPlayer", import(".GuidePlayer"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.signTrs = {}
end

slot0_0.OnExecution = function(slot0_1, slot1_1, slot2)
	seriesAsync({
		function (slot0)
			slot0_1:loadSigns(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:InitSign(slot1_1, slot0)
		end
	}, slot2)
end

slot0_0.loadSigns = function(slot0_1, slot1, slot2)
	local slot4
	slot4 = {}

	for slot8, slot9_1 in ipairs(slot1:GetSignList()) do
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadSignRes(slot9_1, function (slot0)
				table.insert(slot0_1.signTrs, slot0)
				slot0_2()
			end)
		end)
	end

	parallelAsync(slot4, slot2)
end

slot0_0.LoadSignRes = function(slot0, slot1_1, slot2_1)
	local slot3
	slot3 = slot0.uiLoader

	slot3:Load(slot1_1.signName, function (slot0)
		if slot1_1.atlasName and slot1_1.fileName then
			setImageSprite(findTF(slot0, "shadow"), LoadSprite(slot1_1.atlasName, slot1_1.fileName), true)
		end

		slot0.localPosition = slot1_1.pos
		slot0.eulerAngles = Vector3(0, 0, 0)
		slot0.localScale = Vector3.one

		setActive(slot0, true)

		if slot2_1 then
			slot2_1(slot0)
		end
	end)
end

slot0_0.InitSign = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetSignType()

	if slot3 == GuideShowSignStep.SIGN_TYPE_2 then
		slot0:UpdateSign2(slot1, slot2)
	elseif slot3 == GuideShowSignStep.SIGN_TYPE_3 then
		slot0:UpdateSign3(slot1, slot2)
	else
		slot0:UpdateCommonSign(slot1, slot2)
	end
end

slot0_0.UpdateSign2 = function(slot0, slot1, slot2)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot0.signTrs[1]
	slot4_1 = findTF(slot3_1, "btn")

	if slot1:ShouldClick() then
		local slot5_1
		setActive(slot3_1, false)

		slot5_1 = slot1:GetClickData()

		slot0:SearchUI(slot5_1, function (slot0)
			if IsNil(slot0) then
				pg.NewGuideMgr.GetInstance():Stop()

				return
			end

			slot3_1.localPosition = slot3_1.parent:InverseTransformPoint(slot0.position) - Vector3(slot0.sizeDelta.x * (slot0.pivot.x - 0.5), slot0.sizeDelta.y * (slot0.pivot.y - 0.5), 0)
			slot4_1.sizeDelta = slot0.sizeDelta + slot5_1.sizeDeltaPlus

			setActive(slot3_1, true)
		end)
	elseif slot1:ExistClickArea() then
		slot4_1.sizeDelta = slot1:GetClickArea()
	end

	slot5 = GetOrAddComponent(slot4_1, typeof(UILongPressTrigger))

	slot5.onLongPressed:RemoveAllListeners()
	slot5.onReleased:RemoveAllListeners()

	if slot1:GetTriggerType() == 1 then
		slot5.onLongPressed:AddListener(slot2)
	else
		slot5.onReleased:AddListener(slot2)
	end
end

slot0_0.UpdateSign3 = function(slot0, slot1, slot2)
	slot0.signTrs[1].sizeDelta = slot1:GetClickArea()

	slot2()
end

slot0_0.UpdateCommonSign = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetExitDelay()

	if slot3 <= 0 then
		slot2()
	else
		Timer.New(slot2, slot3, 1):Start()
	end
end

slot0_0.OnClear = function(slot0)
	slot0.signTrs = {}
end

return slot0_0
