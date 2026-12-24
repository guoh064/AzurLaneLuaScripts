local slot0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleUnitEvent
slot2_0 = slot0.Battle.BattleAirFighterUnit
slot0.Battle.BattleAirFighterCharacter = class("BattleAirFighterCharacter", slot0.Battle.BattleAircraftCharacter)
slot0.Battle.BattleAirFighterCharacter.__name = "BattleAirFighterCharacter"
slot3_0 = slot0.Battle.BattleAirFighterCharacter

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)

	slot0._scaleVector = Vector3(1, 1, 1)
end

slot3_0.SetUnitData = function(slot0, slot1)
	slot0._unitData = slot1

	slot0:AddUnitEvent()
	slot1:SetUnVisitable()
end

slot3_0.AddModel = function(slot0, slot1)
	slot0:SetGO(slot1)
	slot0:SetBoneList()
	slot0._unitData:ActiveCldBox()
end

slot3_0.Update = function(slot0)
	local slot1
	if not slot0._go or IsNil(slot0._go) then
		return
	end

	slot0:UpdateMatrix()
	slot0:UpdateUIComponentPosition()
	slot0:UpdateHPPop()
	slot0:UpdateHPPopContainerPosition()
	slot0:UpdateHPBarPosition()
	slot0:UpdatePosition()
	slot0:UpdateHpBar()

	slot1 = slot0._unitData:GetStrikeState()

	if slot1 == slot2_0.STRIKE_STATE_DOWN or slot1 == slot2_0.STRIKE_STATE_ATTACK or slot1 == slot2_0.STRIKE_STATE_UP then
		slot0:UpdateShadow()
	end
end

slot3_0.AddUnitEvent = function(slot0)
	slot3_0.super.AddUnitEvent(slot0)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.AIR_STRIKE_STATE_CHANGE, slot0.onStrikeStateChange)
end

slot3_0.RemoveUnitEvent = function(slot0)
	slot3_0.super.RemoveUnitEvent(slot0)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.AIR_STRIKE_STATE_CHANGE)
end

slot3_0.SyncStrikeState = function(slot0)
	local slot1, slot2
	slot1 = slot0._unitData:GetStrikeState()

	if not slot0._tf or IsNil(slot0._tf) then
		return
	end

	if slot1 == slot2_0.STRIKE_STATE_FLY then
		slot2 = (12 / (slot0._unitData:GetFormationIndex() + 3) + 1) * slot0._unitData:GetSize()

		slot0._scaleVector:Set(slot2, slot2, slot2)

		slot0._tf.localScale = slot0._scaleVector

		if slot0._HPBar and not IsNil(slot0._HPBar) then
			slot0._HPBar:SetActive(false)
		end

		if slot0._shadow and not IsNil(slot0._shadow) then
			slot0._shadow:SetActive(false)
		end
	else
		slot2 = slot0._unitData:GetSize()

		slot0._scaleVector:Set(((slot1 == slot2_0.STRIKE_STATE_BACKWARD or slot1 == slot2_0.STRIKE_STATE_RECYCLE) and 1 or -1) * slot2, slot2, slot2)

		slot0._tf.localScale = slot0._scaleVector

		if slot0._HPBar and not IsNil(slot0._HPBar) then
			slot0._HPBar:SetActive(true)
		end

		if slot0._shadow and not IsNil(slot0._shadow) then
			slot0._shadow:SetActive(true)
		end
	end
end

slot3_0.onStrikeStateChange = function(slot0)
	slot0:SyncStrikeState()
end
