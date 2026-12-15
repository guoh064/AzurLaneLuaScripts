local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffAuraSquare", slot0_0.Battle.BattleBuffAura)
slot0_0.Battle.BattleBuffAuraSquare = slot1_0
slot1_0.__name = "BattleBuffAuraSquare"
slot2_0 = slot0_0.Battle.BattleConst
slot3_0 = slot0_0.Battle.BattleConfig

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17
	slot3 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot4, slot5, slot6, slot7 = slot3:GetTotalBounds()
	slot8 = slot7 - slot6
	slot9 = slot4 - slot5
	slot10 = slot5 + slot9 * 0.5
	slot11 = slot6 + slot8 * 0.5
	slot0_1._unit = slot1
	slot0_1._buffLevel = slot2:GetLv()
	slot12 = slot0_1._tempData.arg_list
	slot0_1._arraWidth = slot12.cld_data.box.width or slot8
	slot0_1._auraHeight = slot12.cld_data.box.height or slot9
	slot0_1._buffID = slot12.buff_id
	slot0_1._friendly = slot12.friendly_fire or false
	slot0_1._frontOffset = slot12.cld_data.box.front_offset or 0
	slot13, slot14, slot15 = slot0_1:getAreaCldFunc(slot1)
	slot16 = slot1:GetIFF()
	slot0_1._aura = slot3:SpawnLastingCubeArea(slot2_0.AOEField.SURFACE, slot16, slot1:GetPosition(), slot0_1._arraWidth, slot0_1._auraHeight, 0, slot13, slot14, slot0_1._friendly, nil, slot15, false)
	slot17 = slot0_0.Battle.BattleAOEScaleableComponent.New(slot0_1._aura)

	slot17:SetReferenceUnit(slot1)
	slot17:ConfigData(slot17.FILL, {
		upperBound = slot4,
		lowerBound = slot5,
		rearBound = slot16 == slot3_0.FRIENDLY_CODE and slot6 or slot7,
		frontOffset = slot0_1._frontOffset
	})

	slot0_1._effectIndex = "BattleBuffAuraSquare" .. slot0_1._buffID

	slot1:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.ADD_EFFECT, {
		index = slot0_1._effectIndex,
		effect = slot12.effect,
		fillFunc = function (slot0)
			return slot0_1._aura:GetPosition(), slot0_1._aura:GetWidth(), slot0_1._aura:GetHeight()
		end
	}))
end

slot1_0.Clear = function(slot0)
	slot0._unit:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CANCEL_EFFECT, {
		index = slot0._effectIndex
	}))
	slot1_0.super.Clear(slot0)
end
