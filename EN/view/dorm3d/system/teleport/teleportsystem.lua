local slot0_0
slot0_0 = class("TeleportSystem", import("view.dorm3d.Core.BaseSystem"))
slot0_0.MAX_DISTANCE = 1.5

slot0_0.OnInit = function(slot0)
	slot1 = slot0:GetRoom().id

	warning("TeleportSystem Init for room:", slot1)

	slot0.configs = pg.dorm3d_teleport.get_id_list_by_room_id[slot1] or {}
	slot0.boundTriggers = {}

	slot0:BindClickFunc()
end

slot0_0.BindClickFunc = function(slot0_1)
	slot0_1:ClearClickBindings()
	_.each(slot0_1.configs, function (slot0)
		local slot1, slot4, slot2_2, slot3_2
		slot1 = pg.dorm3d_teleport[slot0]

		warning(slot1)

		slot2_2 = slot0_1:GetSceneItem(slot1.item_path)

		if not slot2_2 then
			return
		end

		slot3_2 = pg.dorm3d_zone_template[slot1.teleport_zone]
		slot3_2 = slot3_2 and pg.dorm3d_zone_template[slot1.teleport_zone].watch_camera

		assert(slot3_2, "invalid zone:" .. tostring(slot1.teleport_zone))

		slot4 = GetOrAddComponent(slot2_2, typeof(EventTriggerListener))

		slot4:AddPointClickFunc(function (slot0, slot1)
			local slot3
			if slot0_1:GetIsInFurnitureSelect() then
				return
			end

			slot3 = CameraMgr.instance:Raycast(slot0_1:GetSceneRaycaster(), slot1.position):ToTable()

			if #slot3 > 0 then
				if slot3[1].gameObject.transform ~= slot2_2.transform then
					return
				end

				if slot0_0.MAX_DISTANCE < Vector3.Distance(slot0_1:GetPlayer().transform.position, slot2_2.transform.position) then
					return
				end

				slot0_1:Emit(Dorm3dRoomTemplateScene.SHIFT_ZONE_SAFE, slot3_2)
			end
		end)

		slot0_1.boundTriggers[slot2_2] = slot4
	end)
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(Dorm3dRoomTemplateScene.ART_SCENE_WILL_CHANGE, function ()
		slot0_1:ClearClickBindings()
	end)
	slot0_1:Bind(Dorm3dRoomTemplateScene.ART_SCENE_CHANGED, function (slot0, slot1, slot2)
		if slot2 then
			slot0_1:BindClickFunc()
		end
	end)
end

slot0_0.OnHandleNotification = function(slot0, slot1, slot2)
end

slot0_0.GetInterests = function()
	return {}
end

slot0_0.OnDispose = function(slot0)
	slot0:ClearClickBindings()
end

slot0_0.ClearClickBindings = function(slot0)
	slot1 = pairs
	slot2 = slot0.boundTriggers or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:RemovePointClickFunc()
	end

	slot0.boundTriggers = {}
end

return slot0_0
