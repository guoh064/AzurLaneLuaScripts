local slot0, slot1, slot2, slot3_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConst
slot2 = slot0.Battle.BattleConfig
slot3_0 = class("BattleAOEScaleableComponent")
slot0.Battle.BattleAOEScaleableComponent = slot3_0
slot3_0.__name = "BattleAOEScaleableComponent"
slot3_0.FILL = 1
slot3_0.EXPEND = 2

slot3_0.Ctor = function(slot0_1, slot1)
	local slot2_1
	slot0_1._area = slot1

	slot0_1._area:AppendComponent(slot0_1)

	slot2_1 = slot0_1._area.Settle

	slot0_1._area.Settle = function()
		slot0_1:updateScale()
		slot2_1(slot0_1._area)
	end
end

slot3_0.Dispose = function(slot0)
	slot0._area = nil
	slot0._referenceUnit = nil
end

slot3_0.SetReferenceUnit = function(slot0, slot1)
	slot0._referenceUnit = slot1
	slot0._referencePoint = Clone(slot1:GetPosition())
end

slot3_0.ConfigData = function(slot0, slot1, slot2)
	if slot1 == slot3_0.FILL then
		slot0.updateScale = slot3_0.doFill
		slot0._upperBound = slot2.upperBound
		slot0._lowerBound = slot2.lowerBound
		slot0._rearBound = slot2.rearBound
		slot0._frontOffset = slot2.frontOffset
	elseif slot1 == slot3_0.EXPEND then
		slot0._area:SetFXStatic(false)

		slot0.updateScale = slot3_0.doExpend
		slot0._expendDuration = slot2.expendDuration
		slot0._widthExpendSpeed = slot2.widthSpeed
		slot0._heightExpendSpeed = slot2.heightSpeed
		slot0._expendStartTime = pg.TimeMgr.GetInstance():GetCombatTime()
		slot0._lastExpendTime = pg.TimeMgr.GetInstance():GetCombatTime()
	end
end

slot3_0.doFill = function(slot0)
	local slot1
	slot1 = setmetatable({}, {
		__index = slot0._referenceUnit:GetPosition()
	})
	slot2 = slot0._area:GetIFF()
	slot3 = math.abs(slot0._upperBound - slot0._lowerBound)
	slot4 = slot0._frontOffset * 2

	slot0._area:SetWidth(slot4)
	slot0._area:SetHeight(slot3)
	slot0._area:GetCldComponent():ResetSize(slot4, 5, slot3)

	slot0._referencePoint.x = slot1.x
	slot0._referencePoint.z = slot3 * 0.5 + slot0._lowerBound

	slot0._area:SetPosition(slot0._referencePoint)
end

slot3_0.doExpend = function(slot0)
	local slot1
	slot1 = pg.TimeMgr.GetInstance():GetCombatTime()

	if slot1 - slot0._expendStartTime < slot0._expendDuration then
		slot2 = slot0._area:GetWidth()
		slot3 = slot0._area:GetHeight()
		slot4 = slot1 - slot0._lastExpendTime

		slot0._area:SetWidth(slot2 + slot0._widthExpendSpeed * slot4)
		slot0._area:SetHeight(slot3 + slot0._heightExpendSpeed * slot4)
		slot0._area:GetCldComponent():ResetSize(slot2, 5, slot3)
	end
end
