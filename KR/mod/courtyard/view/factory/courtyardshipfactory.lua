slot0 = class("CourtYardShipFactory")

slot0.Ctor = function(slot0, slot1)
	slot0.poolMgr = slot1
end

slot0.Make = function(slot0_1, slot1_1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot0_1.poolMgr:GetShipPool():Dequeue()
	slot3_1 = SpineRole.New(slot1_1)
	slot4_1 = nil
	slot4_1 = (slot1_1:GetShipType() ~= CourtYardConst.SHIP_TYPE_OTHER or CourtYardOtherPlayerShipModule.New(slot1_1, slot2_1, slot3_1)) and ({
		CourtYardShipModule,
		CourtYardVisitorShipModule,
		CourtYardFeastShipModule,
		CourtYardReversePacmanShipModule
	})[slot1_1:GetShipType()].New(slot1_1, slot2_1, slot3_1)
	slot5 = slot1_1:GetPrefab()

	seriesAsync({
		function (slot0)
			slot3_1:Load(slot0, true)
		end,
		function (slot0)
			slot0_1:MakeAttachments(slot2_1, slot1_1, slot0)
		end
	}, function ()
		if IsNil(slot2_1) then
			return
		end

		slot3_1:SetName("model")
		slot3_1:SetLocalScale(Vector3.one)
		slot3_1:SetSizeDelta(Vector2.New(200, 500))
		slot3_1:SetParent(slot2_1)
		slot3_1:SetSiblingIndex(2)
		setActive(slot2_1, true)
		slot4_1:OnIconLoaed()
		slot4_1:Init()
	end)

	return slot4_1
end

slot0.MakeAttachments = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	if slot2:GetShipType() == CourtYardConst.SHIP_TYPE_FEAST then
		slot4 = ResourceMgr.Inst

		slot4:getAssetAsync("ui/CourtYardFeastAttachments", "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if slot0_1.exited then
				return
			end

			Object.Instantiate(slot0, slot1_1.transform).name = "feastAttachments"

			slot3_1()
		end), true, true)
	elseif slot2:GetShipType() == CourtYardConst.SHIP_TYPE_REVERSE_PACMAN then
		slot4 = ResourceMgr.Inst

		slot4:getAssetAsync("ui/CourtYardReversePacmanAttachments", "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if slot0_1.exited then
				return
			end

			Object.Instantiate(slot0, slot1_1.transform).name = "reversePacmanAttachments"

			slot3_1()
		end), true, true)
	else
		slot3_1()
	end
end

slot0.Dispose = function(slot0)
	slot0.exited = true
end

return slot0
