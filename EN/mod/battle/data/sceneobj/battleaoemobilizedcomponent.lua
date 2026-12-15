local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConst
slot2_0 = class("BattleAOEMobilizedComponent")
slot0.Battle.BattleAOEMobilizedComponent = slot2_0
slot2_0.__name = "BattleAOEMobilizedComponent"
slot2_0.STAY = 0
slot2_0.FOLLOW = 1
slot2_0.REFERENCE = 2

slot2_0.Ctor = function(slot0_1, slot1)
	local slot2_1
	slot0_1._area = slot1

	slot0_1._area:AppendComponent(slot0_1)

	slot2_1 = slot0_1._area.Settle

	slot0_1._area.Settle = function()
		slot0_1:updatePosition()
		slot2_1(slot0_1._area)
	end
end

slot2_0.Dispose = function(slot0)
	slot0._area = nil
	slot0._referenceUnit = nil
end

slot2_0.SetReferenceUnit = function(slot0, slot1)
	slot0._referenceUnit = slot1
	slot0._referencePoint = Clone(slot1:GetPosition())
end

slot2_0.ConfigData = function(slot0, slot1, slot2)
	if slot1 == slot2_0.STAY then
		slot0.updatePosition = slot2_0.doStay
	elseif slot1 == slot2_0.FOLLOW then
		slot0.updatePosition = slot2_0.doFollow
	elseif slot1 == slot2_0.REFERENCE then
		slot0.updatePosition = slot2_0.doReference
		slot0._speedVector = Vector3.New(slot2.speedX, 0, 0)
	end
end

slot2_0.doStay = function()
end

slot2_0.doFollow = function(slot0)
	slot0._area:SetPosition(setmetatable({}, {
		__index = slot0._referenceUnit:GetPosition()
	}))
end

slot2_0.doReference = function(slot0)
	slot0._referencePoint:Add(slot0._speedVector)
	slot0._area:SetPosition(slot0._referencePoint)
end
