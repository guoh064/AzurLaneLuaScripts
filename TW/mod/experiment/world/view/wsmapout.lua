slot0 = class("WSMapOut", import("...BaseEntity"))
slot0.Fields = {
	map = "table",
	gid = "number",
	emotion = "string",
	transform = "userdata",
	emotionTFs = "table",
	fleet = "table",
	requestDic = "table"
}
slot0.Listeners = {
	onUpdateFleetEmotion = "OnUpdateFleetEmotion",
	onUpdateSelectedFleet = "OnUpdateSelectedFleet"
}

slot0.Build = function(slot0)
end

slot0.Setup = function(slot0)
	pg.DelegateInfo.New(slot0)

	slot0.emotionTFs = {}
	slot0.requestDic = {}
end

slot0.Dispose = function(slot0)
	slot0:RemoveFleetListener(slot0.fleet)
	slot0:RemoveMapListener()

	for slot4, slot5 in pairs(slot0.requestDic) do
		slot0:GetLoader():CancelRequest(slot5)
	end

	slot0.requestDic = nil

	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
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
	end
end

slot0.AddFleetListener = function(slot0, slot1)
	if slot1 then
		slot1:AddListener(WorldMapFleet.EventUpdateLocation, slot0.onUpdateFleetEmotion)
	end
end

slot0.RemoveFleetListener = function(slot0, slot1)
	if slot1 then
		slot1:RemoveListener(WorldMapFleet.EventUpdateLocation, slot0.onUpdateFleetEmotion)
	end
end

slot0.OnUpdateSelectedFleet = function(slot0)
	local slot1
	slot1 = slot0.map:GetFleet()

	if slot0.fleet ~= slot1 then
		slot0:RemoveFleetListener(slot0.fleet)

		slot0.fleet = slot1

		slot0:AddFleetListener(slot0.fleet)
	end

	slot0:OnUpdateFleetEmotion()
end

slot0.OnUpdateFleetEmotion = function(slot0_1)
	local slot2, slot3, slot5, slot1_1
	if not slot0_1.map.active then
		return
	end

	slot1_1 = slot0_1.map:GetCell(slot0_1.fleet.row, slot0_1.fleet.column):GetEmotion()
	slot2 = nil

	if slot0_1.emotion ~= slot1_1 then
		slot3 = {}

		if slot0_1.emotion and slot0_1.emotionTFs[slot0_1.emotion] then
			setActive(slot0_1.emotionTFs[slot0_1.emotion], false)
		end

		slot0_1.emotion = slot1_1

		if slot1_1 then
			if slot0_1.emotionTFs[slot1_1] then
				setActive(slot0_1.emotionTFs[slot0_1.emotion], true)
			else
				if slot0_1.requestDic[slot1_1] then
					slot0_1:GetLoader():CancelRequest(slot0_1.requestDic[slot1_1])

					slot0_1.requestDic[slot1_1] = nil
				end

				slot5 = slot0_1:GetLoader()
				slot0_1.requestDic[slot1_1] = slot5:GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
					setParent(slot0, slot0_1.transform)
					setActive(slot0, true)

					slot0_1.emotionTFs[slot1_1] = tf(slot0)
				end)
			end
		end
	end
end

return slot0
