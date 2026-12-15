slot0 = class("WSPortLeft", import("...BaseEntity"))
slot0.Fields = {
	map = "table",
	rtFleet = "userdata",
	rtVanguard = "userdata",
	gid = "number",
	rtShip = "userdata",
	transform = "userdata",
	fleet = "table",
	rtMain = "userdata",
	rtBG = "userdata"
}
slot0.Listeners = {
	onUpdateShip = "OnUpdateShip",
	onUpdateSelectedFleet = "OnUpdateSelectedFleet"
}

slot0.Setup = function(slot0)
	pg.DelegateInfo.New(slot0)
	slot0:Init()
end

slot0.Dispose = function(slot0)
	slot0:RemoveMapListener()
	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
end

slot0.Init = function(slot0)
	slot0.rtBG = slot0.transform:Find("bg")
	slot0.rtFleet = slot0.rtBG:Find("fleet")
	slot0.rtMain = slot0.rtFleet:Find("main")
	slot0.rtVanguard = slot0.rtFleet:Find("vanguard")
	slot0.rtShip = slot0.rtFleet:Find("shiptpl")

	setActive(slot0.rtShip, false)
end

slot0.UpdateMap = function(slot0, slot1)
	if slot0.map ~= slot1 or slot0.gid ~= slot1.gid then
		slot0:RemoveMapListener()

		slot0.map = slot1
		slot0.gid = slot1.gid

		slot0:AddMapListener()
		slot0:OnUpdateSelectedFleet()
	end
end

slot0.AddMapListener = function(slot0)
	if slot0.map then
		slot0.map:AddListener(WorldMap.EventUpdateFIndex, slot0.onUpdateSelectedFleet)
	end
end

slot0.RemoveMapListener = function(slot0)
	if slot0.map then
		slot0.map:RemoveListener(WorldMap.EventUpdateFIndex, slot0.onUpdateSelectedFleet)
		slot0:RemoveFleetListener(slot0.fleet)
	end
end

slot0.AddFleetListener = function(slot0_1, slot1)
	if slot1 then
		_.each(slot1:GetShips(true), function (slot0)
			slot0:AddListener(WorldMapShip.EventHpRantChange, slot0_1.onUpdateShip)
		end)
	end
end

slot0.RemoveFleetListener = function(slot0_1, slot1)
	if slot1 then
		_.each(slot1:GetShips(true), function (slot0)
			slot0:RemoveListener(WorldMapShip.EventHpRantChange, slot0_1.onUpdateShip)
		end)
	end
end

slot0.OnUpdateSelectedFleet = function(slot0)
	local slot1
	slot1 = slot0.map:GetFleet()

	if slot0.fleet ~= slot1 then
		slot0:RemoveFleetListener(slot0.fleet)

		slot0.fleet = slot1

		slot0:AddFleetListener(slot0.fleet)
		slot0:UpdateShipList(slot0.rtMain, slot0.fleet:GetTeamShipVOs(TeamType.Main, true))
		slot0:UpdateShipList(slot0.rtVanguard, slot0.fleet:GetTeamShipVOs(TeamType.Vanguard, true))
	end
end

slot0.OnUpdateShip = function(slot0, slot1, slot2)
	local slot4
	slot3 = slot0.map:GetFleet(slot2.fleetId)

	assert(slot3, "can not find fleet: " .. slot2.fleetId)

	slot4 = slot3:GetFleetType()

	if slot4 == FleetType.Normal then
		slot0:UpdateShipList(slot0.rtMain, slot0.fleet:GetTeamShipVOs(TeamType.Main, true))
		slot0:UpdateShipList(slot0.rtVanguard, slot0.fleet:GetTeamShipVOs(TeamType.Vanguard, true))
	elseif slot4 == FleetType.Submarine then
		slot0:UpdateShipList(slot0.rtSubmarine, slot0.submarineFleet:GetTeamShipVOs(TeamType.Submarine, true))
	end
end

slot0.UpdateShipList = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = UIItemList.New(slot1, slot0.rtShip)

	slot3:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]
			slot4 = WorldConst.FetchWorldShip(slot3.id)

			updateShip(slot2, slot3)

			slot5 = findTF(slot2, "HP_POP")

			setActive(slot5, true)
			setActive(findTF(slot5, "heal"), false)
			setActive(findTF(slot5, "normal"), false)

			slot6 = findTF(slot2, "blood")
			slot7 = findTF(slot2, "blood/fillarea/green")
			slot8 = findTF(slot2, "blood/fillarea/red")
			slot9 = not slot4:IsHpSafe()

			setActive(slot7, not slot9)
			setActive(slot8, slot9)

			slot11 = slot6
			slot6.GetComponent(slot11, typeof(Slider)).fillRect = slot9 and slot8 or slot7

			setSlider(slot6, 0, 10000, slot4.hpRant)
			setActive(slot2:Find("agony"), slot9)
			setActive(slot2:Find("broken"), slot4:IsBroken())
		end
	end)
	slot3:align(#slot2_1)
end

return slot0
