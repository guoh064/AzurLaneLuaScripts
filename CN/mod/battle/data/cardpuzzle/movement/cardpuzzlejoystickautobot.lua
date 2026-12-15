local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.CardPuzzleJoyStickAutoBot = class("CardPuzzleJoyStickAutoBot")
slot1_0 = slot0_0.Battle.CardPuzzleJoyStickAutoBot
slot1_0.__name = "CardPuzzleJoyStickAutoBot"
slot1_0.RANDOM = "RandomStrategy"
slot1_0.MOVE_TO = "RandomStrategy"
slot1_0.CARD_PUZZLE_CONTROL = "CardPuzzleControlStrategy"

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot0._dataProxy = slot1
	slot0._fleetVO = slot2

	slot0:init()
end

slot1_0.UpdateFleetArea = function(slot0)
	if slot0._strategy then
		slot0._strategy:SetBoardBound(slot0._fleetVO:GetFleetBound())
	end
end

slot1_0.FleetFormationUpdate = function(slot0)
end

slot1_0.SetActive = function(slot0_1, slot1)
	slot0_1._active = slot1

	if slot1 then
		slot0_1._fleetVO:SetMotionSource(function ()
			return slot0_1._strategy:Output()
		end)
	else
		slot0_1._fleetVO:SetMotionSource()
	end
end

slot1_0.SwitchStrategy = function(slot0, slot1)
	if slot0._strategy then
		slot0._strategy:Dispose()
	end

	slot0._strategy = slot0_0.Battle[slot1 or slot1_0.CARD_PUZZLE_CONTROL].New(slot0._fleetVO)

	slot0:UpdateFleetArea()
	slot0._strategy:Input(slot0._dataProxy:GetFoeShipList(), slot0._dataProxy:GetFoeAircraftList())
end

slot1_0.init = function(slot0)
	slot0:SwitchStrategy()
end

slot1_0.Dispose = function(slot0)
	if slot0._strategy then
		slot0._strategy:Dispose()
	end

	slot0._dataProxy = nil
end
