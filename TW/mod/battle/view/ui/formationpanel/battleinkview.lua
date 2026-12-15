local slot0, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleVariable
slot2_0 = class("BattleInkView")
slot0.Battle.BattleInkView = slot2_0
slot2_0.__name = "BattleInkView"
slot2_0.ANIMATION_STATE_INITIAL = "intial"
slot2_0.ANIMATION_STATE_IDLE = "idle"
slot2_0.ANIMATION_STATE_FINALE = "int"

slot2_0.Ctor = function(slot0, slot1)
	slot0._go = slot1

	slot0:init()
end

slot2_0.init = function(slot0)
	slot0._tf = slot0._go.transform
	slot0._hollowTpl = slot0._tf:Find("ink_tpl")
	slot0._hollowContainer = slot0._tf:Find("container")
	slot0._unitHollowList = {}
	slot0._state = slot2_0.ANIMATION_STATE_IDLE
end

slot2_0.IsActive = function(slot0)
	return slot0._isActive
end

slot2_0.Update = function(slot0)
	for slot4, slot5 in pairs(slot0._unitHollowList) do
		if slot4:IsAlive() then
			slot5.hollow.position = slot1_0.CameraPosToUICamera(slot5.pos:Copy(slot4:GetPosition()) + Vector3(0, 0, 0))
		else
			slot0:RemoveHollow(slot4)
		end
	end
end

slot2_0.SetActive = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1._isActive = slot1

	if slot1 then
		slot0_1._state = slot2_0.ANIMATION_STATE_INITIAL

		for slot6, slot7_1 in ipairs(slot2) do
			slot0_1:AddHollow(slot7_1)
		end

		setActive(slot0_1._go, true)
	else
		slot3 = true

		for slot7_1, slot8 in pairs(slot0_1._unitHollowList) do
			slot0_1.doHollowScaleAnima(slot8.hollow, 125, 0.3, slot3 and function ()
				slot0_1:RemoveHollow(slot7_1)
				setActive(slot0_1._go, false)

				slot0_1._state = slot2_0.ANIMATION_STATE_IDLE
			end or nil)

			slot3 = false
		end
	end
end

slot2_0.AddHollow = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:GetAttrByName("blindedHorizon")
	slot3 = slot0._unitHollowList[slot1]

	if slot3 then
		if slot3.range ~= slot2 then
			slot0.doHollowScaleAnima(slot3.hollow, slot2)
		end

		slot3.range = slot2

		return
	elseif slot2 == 0 then
		return
	end

	slot4 = cloneTplTo(slot0._hollowTpl, slot0._hollowContainer)
	slot4.localScale = Vector3(125, 125, 0)

	slot0.doHollowScaleAnima(slot4, slot2)

	slot5 = Vector3.zero

	slot5:Copy(slot1:GetPosition())

	slot0._unitHollowList[slot1] = {
		range = slot2,
		hollow = slot4,
		pos = slot5
	}
end

slot2_0.RemoveHollow = function(slot0, slot1, slot2)
	slot4 = slot0._unitHollowList[slot1].hollow.gameObject

	LeanTween.cancel(slot4)
	Destroy(slot4)

	slot0._unitHollowList[slot1] = nil
end

slot2_0.UpdateHollow = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0:AddHollow(slot6)
	end
end

slot2_0.doHollowScaleAnima = function(slot0, slot1, slot2, slot3_1)
	local slot5
	LeanTween.cancel(go(slot0))

	slot5 = LeanTween.scale(slot0, Vector3(slot1, slot1, 0), slot2 or 0.5)

	if slot3_1 then
		slot5:setOnComplete(System.Action(function ()
			slot3_1()
		end))
	end
end

slot2_0.Dispose = function(slot0)
	slot0:SetActive(false)

	for slot4, slot5 in pairs(slot0._unitHollowList) do
		slot6 = slot5.hollow.gameObject

		LeanTween.cancel(slot6)
		Destroy(slot6)
	end

	slot0._go = nil
	slot0._tf = nil
	slot0._unitHollowList = nil
end
