local slot3, slot0_0, slot1_0, slot2_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleConfig
slot3 = class("BattleEffectArea")
slot0_0.Battle.BattleEffectArea = slot3
slot3.__name = "BattleEffectArea"
slot4_0 = Vector3(0, 3.5, -5)

slot3.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1
	slot0._aoeData = slot2
	slot0._topCover = slot3

	slot0:Init()
end

slot3.Init = function(slot0_1)
	slot0_1._tf = slot0_1._go.transform
	slot0_1._areaType = slot0_1._aoeData:GetAreaType()

	if slot0_1._areaType == slot1_0.AreaType.CUBE or slot0_1._areaType == slot1_0.AreaType.ELLIPSE then
		slot0_1.UpdateScale = slot0_1.updateCubeScale
	elseif slot0_1._areaType == slot1_0.AreaType.COLUMN then
		slot0_1.UpdateScale = slot0_1.updateColumnScale
	end

	if slot0_1._aoeData:GetIFF() == slot2_0.FOE_CODE then
		slot0_1.GetAngle = function()
			return slot0_1._aoeData:GetAngle() * -1 + 180
		end
	else
		slot0_1.GetAngle = function()
			return slot0_1._aoeData:GetAngle() * -1
		end
	end

	slot0_1:Update()
end

slot3.Update = function(slot0)
	slot0:UpdateScale()
	slot0:UpdatePosition()
	slot0:UpdateRotation()
end

slot3.updateCubeScale = function(slot0)
	local slot1, slot2
	slot1 = 1
	slot2 = 1

	if not slot0._aoeData:GetFXStatic() then
		slot1 = slot0._aoeData:GetWidth() * slot0._aoeData:GetIFF()
		slot2 = slot0._aoeData:GetHeight()
	end

	if slot1 == slot0._preWidth and slot2 == slot0._preHeight then
		return
	end

	slot0._tf.localScale = Vector3(slot1, 1, slot2)
	slot0._preWidth = slot1
	slot0._preHeight = slot2
end

slot3.updateColumnScale = function(slot0)
	local slot1
	slot1 = slot0._aoeData:GetRange()

	if slot1 == slot0._preRange then
		return
	end

	slot0._tf.localScale = Vector3(slot1, 1, slot1)
	slot0._preRange = slot1
end

slot3.UpdatePosition = function(slot0)
	if slot0._topCover then
		slot0._tf.position = slot0._aoeData:GetPosition() + slot4_0
	else
		slot0._tf.position = slot0._aoeData:GetPosition()
	end
end

slot3.UpdateRotation = function(slot0)
	local slot1
	slot1 = slot0:GetAngle()

	if slot0._preAngle == slot1 then
		return
	end

	slot0._tf.localEulerAngles = Vector3(0, slot1, 0)
	slot0._preAngle = slot1
end

slot3.Dispose = function(slot0)
	slot0_0.Battle.BattleResourceManager.GetInstance():DestroyOb(slot0._go)

	slot0._go = nil
end
