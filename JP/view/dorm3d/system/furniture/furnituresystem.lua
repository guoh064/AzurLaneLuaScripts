local slot0_0
slot0_0 = class("FurnitureSystem", import("view.dorm3d.Core.BaseSystem"))
slot0_0.REFRESH_SLOTS = "FurnitureSystem.REFRESH_SLOTS"
slot0_0.REFRESH_SLOTS_DEFAULT = "FurnitureSystem.REFRESH_SLOTS_DEFAULT"
slot0_0.REFRESH_SLOTS_EMPTY = "FurnitureSystem.REFRESH_SLOTS_EMPTY"
slot0_0.DISPLAY_SLOTS = "FurnitureSystem.DISPLAY_SLOTS"
slot0_0.HIDE_SLOTS = "FurnitureSystem.HIDE_SLOTS"
slot0_0.UPDATE_DISPLAY_SLOTS = "FurnitureSystem.UPDATE_DISPLAY_SLOTS"
slot0_0.REFRESH_DONE = "FurnitureSystem.REFRESH_DONE"

slot0_0.OnInit = function(slot0)
	slot0.slotRoot = slot0:GetFurnitureSlotRoot()

	assert(slot0.slotRoot, "FurnitureSystem requires FurnitureSlots root")

	slot0.slotDict = {}
	slot0.displaySlots = nil
	slot0.slotTriggers = {}
	slot0.cancelSlotLoads = {}
	slot0.slotLoadedRequests = {}
	slot0.artSceneChanging = false

	slot0:InitSlots()
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.REFRESH_SLOTS, function (slot0, slot1, slot2)
		slot0_1:RefreshSlots(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.REFRESH_SLOTS_DEFAULT, function (slot0, slot1)
		slot0_1:RefreshSlotsDefault(slot1)
	end)
	slot0_1:Bind(slot0_0.REFRESH_SLOTS_EMPTY, function (slot0, slot1)
		slot0_1:RefreshSlotsEmpty(slot1)
	end)
	slot0_1:Bind(slot0_0.DISPLAY_SLOTS, function (slot0, slot1)
		slot0_1:DisplayFurnitureSlots(slot1)
	end)
	slot0_1:Bind(slot0_0.HIDE_SLOTS, function ()
		slot0_1:HideFurnitureSlots()
	end)
	slot0_1:Bind(slot0_0.UPDATE_DISPLAY_SLOTS, function (slot0, slot1)
		slot0_1:UpdateDisplaySlots(slot1)
	end)
	slot0_1:Bind(Dorm3dRoomTemplateScene.ART_SCENE_WILL_CHANGE, function ()
		local slot0, slot1
		slot0_1.artSceneChanging = true
		slot0 = pairs
		slot1 = slot0_1.slotDict or {}

		for slot3, slot4 in slot0(slot1) do
			slot4.model = nil
			slot4.sceneHides = {}
		end
	end)
	slot0_1:Bind(Dorm3dRoomTemplateScene.ART_SCENE_CHANGED, function ()
		slot0_1.artSceneChanging = false

		slot0_1:RebindModels()
	end)
end

slot0_0.InitSlots = function(slot0_1)
	local slot1, slot2, slot4_1
	slot1 = slot0_1:GetRoom()

	assert(slot1, "FurnitureSystem requires room")

	slot2 = slot0_1:GetModelRoot()
	slot4_1 = slot2:GetComponentsInChildren(typeof(Transform), true)
	slot4_1 = slot4_1:ToTable()

	_.each(slot1:GetSlots(), function (slot0)
		local slot1, slot3, slot4, slot5, slot6, slot2_2
		slot1 = slot0:GetFurnitureName()
		slot2_2 = slot0:GetConfigID()
		slot3 = slot0_1.slotRoot:Find(tostring(slot2_2))

		if not slot3 then
			errorMsg("Not Find Slot: " .. slot2_2)

			return
		end

		slot4 = {
			trans = slot3,
			name = slot1,
			sceneHides = {}
		}
		slot5 = slot3:Find("Selector")

		if slot5 then
			slot6 = GetOrAddComponent(slot5, typeof(EventTriggerListener))

			slot6:AddPointClickFunc(function ()
				slot0_1:Emit(Dorm3dRoomMediator.ON_CLICK_FURNITURE_SLOT, slot2_2)
			end)
			setActive(slot5, false)

			slot0_1.slotTriggers[slot2_2] = slot6
		end

		for slot9, slot10 in ipairs(slot4_1) do
			if slot10.name == slot1 then
				slot4.model = slot10

				break
			end
		end

		slot0_1.slotDict[slot2_2] = slot4
	end)
end

slot0_0.RefreshSlots = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1, slot5_1, slot6_1, slot7_1
	if slot0_1.artSceneChanging then
		existCall(slot2_1)

		return
	end

	slot1 = slot1 or slot0_1:GetRoom()

	assert(slot1, "FurnitureSystem requires room")

	slot3 = slot1:GetSlots()
	slot4_1 = slot1:GetFurnitures()
	slot5_1 = slot0_1:GetModelRoot()
	slot6_1 = slot0_1:GetLoader()

	slot0_1:Emit(Dorm3dRoomTemplateScene.SHOW_BLOCK)
	slot0_1:CancelSlotLoads()

	slot7_1 = false

	table.ParallelIpairsAsync(slot3, function (slot0, slot1, slot2_2)
		local slot3_2, slot4_2, slot5_2, slot6_2, slot7_2, slot8_2, slot9_2, slot10_2, slot11_2
		slot3_2 = slot1:GetConfigID()
		slot4_2 = slot0_1.slotDict[slot3_2]

		if not slot4_2 then
			return slot2_2()
		end

		slot5_2 = _.detect(slot4_1, function (slot0)
			return slot0:GetSlotID() == slot3_2
		end)
		slot6_2 = slot5_2 and slot5_2:GetModel(slot0_1:GetTimeIndex())
		slot6_2 = slot6_2 or false
		slot7_2 = slot4_2.model

		slot8_2 = function(slot0_3)
			local slot1, slot2
			slot4_2.displayModelName = slot6_2
			slot2 = slot5_2
			slot4_2.furnitureId = slot2 and slot5_2:GetConfigID()

			if slot7_2 then
				setActive(slot7_2, slot6_2 == "")
			end

			table.Foreach(slot4_2.sceneHides or {}, function (slot0, slot1)
				setActive(slot1.trans, slot1.visible)
			end)

			slot4_2.sceneHides = {}

			if not slot0_3 then
				return
			end

			slot1 = slot0_3:getConfig("scene_hides")

			if type(slot1) == "table" and #slot1 > 0 then
				table.Ipairs(slot1, function (slot0, slot1)
					local slot2
					slot2 = slot5_1:Find(slot1)

					assert(slot2, string.format("dorm3d_furniture_template:%d scene_hides missing scene item :%s", slot0_3:GetConfigID(), slot1))
					table.insert(slot4_2.sceneHides, {
						name = slot1,
						trans = slot2,
						visible = isActive(slot2)
					})
					setActive(slot2, false)
				end)
			end
		end

		if slot6_2 == false or slot6_2 == "" then
			slot0_1:CancelSlotRequest(slot0_1.slotLoadedRequests, slot3_2)

			slot4_2.loadedModel = nil

			slot8_2()

			return slot2_2()
		end

		slot9_2 = slot4_2.trans
		slot10_2 = false
		slot11_2 = nil
		slot11_2 = slot6_1:GetPrefab("dorm3d/furniture/prefabs/" .. slot6_2, "", true, function (slot0, slot1)
			slot10_2 = true
			slot0_1.cancelSlotLoads[slot3_2] = nil

			slot0_1:CancelSlotRequest(slot0_1.slotLoadedRequests, slot3_2)

			slot0_1.slotLoadedRequests[slot3_2] = slot1

			setParent(slot0, slot9_2)

			slot4_2.loadedModel = tf(slot0)

			slot8_2(slot5_2)
			slot2_2()
		end)

		if not slot10_2 then
			slot0_1.cancelSlotLoads[slot3_2] = function ()
				slot7_1 = true

				slot6_1:CancelRequest(slot11_2)
				slot2_2()
			end
		end
	end, function ()
		slot0_1:Emit(Dorm3dRoomTemplateScene.HIDE_BLOCK)

		if slot7_1 then
			return
		end

		existCall(slot2_1)
		warning("RefreshSlots", "Done")
		slot0_1:Emit(slot0_0.REFRESH_DONE)
	end)
end

slot0_0.CancelSlotLoads = function(slot0)
	slot1 = pairs
	slot2 = slot0.cancelSlotLoads or {}

	for slot4, slot5 in slot1(slot2) do
		slot0.cancelSlotLoads[slot4] = nil

		slot5()
	end
end

slot0_0.CancelSlotRequest = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1[slot2]

	if not slot3 then
		return
	end

	slot1[slot2] = nil

	slot0:GetLoader():CancelRequest(slot3)
end

slot0_0.RefreshSlotsDefault = function(slot0, slot1)
	local slot2, slot8
	slot2 = Clone(slot0:GetRoom())
	slot2.furnitures = {}

	for slot6, slot7 in ipairs(slot2:GetSlots()) do
		slot8 = slot7:GetDefaultFurniture()

		if slot8 > 0 then
			table.insert(slot2.furnitures, Dorm3dFurniture.New({
				configId = slot8,
				slotId = slot7:GetConfigID()
			}))
		end
	end

	slot0:RefreshSlots(slot2, slot1)
end

slot0_0.RefreshSlotsEmpty = function(slot0, slot1)
	slot2 = Clone(slot0:GetRoom())
	slot2.furnitures = {}

	slot0:RefreshSlots(slot2, slot1)
end

slot0_0.CheckSceneItemActive = function(slot0, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = true
	slot3_1 = nil

	table.Checkout(slot0.slotDict, function (slot0, slot1)
		if underscore.detect(slot1.sceneHides, function (slot0)
			return slot0.trans == slot1_1
		end) then
			slot2_1 = false
			slot3_1 = slot1.furnitureId

			return false
		end
	end)

	return slot2_1, slot3_1
end

slot0_0.GetSlotByID = function(slot0, slot1)
	assert(slot0.isInitialized, "FurnitureSystem is not initialized")

	return slot0.displaySlots and slot0.displaySlots[slot1] and slot0.displaySlots[slot1].trans
end

slot0_0.GetFurnitureRoot = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.slotDict) do
		if slot6.furnitureId == slot1 then
			if slot6.displayModelName == "" then
				return slot6.model
			end

			return slot6.loadedModel
		end
	end
end

slot0_0.HideFurnitureSlots = function(slot0)
	if not slot0.displaySlots then
		return
	end

	slot0:UpdateDisplaySlots({})
	table.Foreach(slot0.displaySlots, function (slot0, slot1)
		local slot2
		slot2 = slot1.trans:Find("Selector")

		if not IsNil(slot2) then
			setActive(slot2, false)
		end
	end)

	slot0.displaySlots = nil
end

slot0_0.DisplayFurnitureSlots = function(slot0_1, slot1)
	slot0_1:HideFurnitureSlots()

	slot0_1.displaySlots = {}

	_.each(slot1, function (slot0)
		local slot1, slot2
		slot1 = slot0_1.slotDict[slot0]
		slot0_1.displaySlots[slot0] = slot1

		if not slot1 then
			errorMsg("Slot " .. slot0 .. " Not Binding Scene Object")

			return
		end

		slot2 = slot1.trans:Find("Selector")

		if slot2 then
			setActive(slot2, true)
		end
	end)
end

slot0_0.UpdateDisplaySlots = function(slot0, slot1_1)
	table.Foreach(slot0.displaySlots, function (slot0, slot1)
		local slot2, slot4, slot5_2
		slot2 = slot1.trans

		if not IsNil(slot2:Find("Selector")) then
			setActive(slot2:Find("Selector/Normal"), slot1_1[slot0] == 0)
			setActive(slot2:Find("Selector/Active"), slot1_1[slot0] == 1)
			setActive(slot2:Find("Selector/Ban"), slot1_1[slot0] == 2)
		end

		slot4 = slot1.model

		if slot1.displayModelName and slot1.displayModelName ~= "" then
			slot4 = slot2:GetChild(slot2.childCount - 1)
		end

		if not slot4 then
			return
		end

		if slot1_1[slot0] == 1 then
			slot5_2 = Color.NewHex("3F83AE73")

			if not slot5_2 then
				slot5_2 = Color.New(0, 0, 0, 0)
			end
		end

		table.IpairsCArray(slot4:GetComponentsInChildren(typeof(Renderer), true), function (slot0, slot1)
			local slot2
			slot2 = slot1.material

			if slot2 and slot2:HasProperty("_FinalTint") then
				slot2:SetColor("_FinalTint", slot5_2)
			end
		end)
	end)
end

slot0_0.OnDispose = function(slot0)
	slot0:CancelSlotLoads()

	slot1 = pairs
	slot2 = slot0.slotTriggers or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:RemovePointClickFunc()
	end

	slot0.slotTriggers = nil
	slot0.displaySlots = nil
	slot0.slotDict = nil
	slot0.slotRoot = nil
end

slot0_0.RebindModels = function(slot0)
	local slot1, slot2_1
	if not slot0.slotDict then
		return
	end

	slot1 = slot0:GetModelRoot()
	slot2_1 = slot1:GetComponentsInChildren(typeof(Transform), true)
	slot2_1 = slot2_1:ToTable()

	table.Foreach(slot0.slotDict, function (slot0, slot1)
		slot1.model = nil
		slot1.sceneHides = {}

		for slot5, slot6 in ipairs(slot2_1) do
			if slot6.name == slot1.name then
				slot1.model = slot6

				break
			end
		end
	end)
end

return slot0_0
