local slot0_0
slot0_0 = class("WSEntranceTpl", import("...BaseEntity"))
slot0_0.Fields = {
	markSigns = "table",
	markTFs = "table",
	world = "table",
	transform = "userdata",
	portCamp = "number",
	entrance = "table",
	tfMap = "userdata",
	tfArea = "userdata"
}
slot0_0.Listeners = {
	onUpdateDisplayMarks = "OnUpdateDisplayMarks"
}
slot0_0.DisplayOrder = {
	"step",
	"task_main",
	"task_collecktion",
	"task",
	"sairen",
	"treasure_sairen",
	"treasure",
	"task_following_main",
	"task_following_boss",
	"task_following"
}
slot0_0.prefabName = {
	task_main = "DSJ_BX05_3D",
	task = "DSJ_BX03_3D",
	port_gray_2 = "mark_port_gray_2",
	port_mark = "mark_port_tip",
	task_following_boss = "DSJ_BX07_3D",
	buff_a = "buff_a",
	buff_h = "buff_h",
	buff_a2 = "buff_a2",
	buff_h2 = "buff_h2",
	port_mark_new = "mark_port_tip_new",
	treasure_sairen = "DSJ_BX06_3D",
	port_2 = "mark_port_2",
	buff_d2 = "buff_d2",
	currency = "currency",
	port_gray_1 = "mark_port_gray_1",
	port_1 = "mark_port_1",
	mate = "mate",
	buff_d = "buff_d",
	task_collecktion = "DSJ_BX08_3D",
	task_following = "DSJ_BX03_3D",
	treasure = "DSJ_BX01_3D",
	sairen = "guangzhu",
	core = "core",
	task_following_main = "DSJ_BX05_3D",
	step = "DSJ_BX05_3D"
}
slot0_0.offsetField = {
	task_main = "offset_pos",
	task_following_main = "offset_pos",
	task_following_boss = "offset_pos",
	task_following = "offset_pos",
	task_collecktion = "offset_pos",
	task = "offset_pos",
	treasure = "offset_pos",
	treasure_sairen = "offset_pos",
	step = "offset_pos"
}

slot0_0.Build = function(slot0)
	slot0.transform = tf(GameObject.New())
end

slot0_0.Setup = function(slot0)
	pg.DelegateInfo.New(slot0)
	slot0:Init()
end

slot0_0.Dispose = function(slot0)
	local slot1
	pg.DelegateInfo.Dispose(slot0)
	slot0:RemoveEntranceListener()

	slot1 = PoolMgr.GetInstance()

	for slot5, slot6 in pairs(slot0.markTFs) do
		slot6.localPosition = Vector3.zero

		slot1:ReturnPrefab("world/mark/" .. slot0_0.prefabName[slot5], slot0_0.prefabName[slot5], go(slot6), true)
	end

	Destroy(slot0.transform)
	slot0:Clear()
end

slot0_0.Init = function(slot0)
	slot0.markTFs = {}
end

slot0_0.UpdateEntrance = function(slot0, slot1, slot2)
	if slot2 or slot0.entrance ~= slot1 then
		slot0:RemoveEntranceListener()
		_.each(slot0.markTFs, function (slot0)
			setActive(slot0, false)
		end)

		slot0.entrance = slot1
		slot0.portCamp = slot0.entrance:HasPort() and pg.world_port_data[slot0.entrance.config.port_map_icon].port_camp or nil

		slot0:AddEntranceListener()
		slot0:InitMarksValue()

		slot0.transform.name = slot0.portCamp and "port_" .. slot1.id or slot1:GetColormaskUniqueID()

		slot0:DoUpdateMark(slot0:GetShowMark(), true)
	end
end

slot0_0.InitMarksValue = function(slot0)
	slot0.markSigns = {}

	for slot5, slot6 in pairs(slot0.entrance:GetDisplayMarks()) do
		slot0.markSigns[slot5] = slot6 > 0
	end
end

slot0_0.AddEntranceListener = function(slot0)
	if slot0.entrance then
		slot0.entrance:AddListener(WorldEntrance.EventUpdateDisplayMarks, slot0.onUpdateDisplayMarks)
	end
end

slot0_0.RemoveEntranceListener = function(slot0)
	if slot0.entrance then
		slot0.entrance:RemoveListener(WorldEntrance.EventUpdateDisplayMarks, slot0.onUpdateDisplayMarks)
	end
end

slot0_0.LoadPrefab = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = PoolMgr.GetInstance()

	slot3_1:GetPrefab("world/mark/" .. slot0_0.prefabName[slot1_1], slot0_0.prefabName[slot1_1], true, function (slot0)
		if slot0_1.markTFs and not slot0_1.markTFs[slot1_1] then
			slot0_1.markTFs[slot1_1] = tf(slot0)

			SetParent(slot0_1.markTFs[slot1_1], slot0_1.transform, false)

			slot0_1.markTFs[slot1_1].localPosition = slot0_1:GetPrefabOffset(slot1_1)

			if slot2_1 then
				SetParent(slot0_1.markTFs[slot1_1], slot2_1, true)
			end

			setActive(slot0_1.markTFs[slot1_1], true)
		else
			slot3_1:ReturnPrefab("world/mark/" .. slot0_0.prefabName[slot1_1], slot0_0.prefabName[slot1_1], slot0, true)
		end
	end)
end

slot0_0.GetPrefabOffset = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.offsetField[slot1] and slot0.entrance.config[slot0_0.offsetField[slot1]]
	slot2 = slot2 or {
		0,
		0
	}

	return Vector3(slot2[1] / PIXEL_PER_UNIT, 0, slot2[2] / PIXEL_PER_UNIT)
end

slot0_0.UpdateMark = function(slot0, slot1, slot2)
	slot0:DoUpdateMark(slot0:GetShowMark(), false)

	slot0.markSigns[slot1] = slot2

	slot0:DoUpdateMark(slot0:GetShowMark(), true)
end

slot0_0.OnUpdateDisplayMarks = function(slot0, slot1, slot2, slot3, slot4)
	slot0:UpdateMark(slot3, slot4)
end

slot0_0.DoUpdateMark = function(slot0, slot1, slot2, slot3)
	if slot1 then
		if slot0.markTFs[slot1] then
			setActive(slot0.markTFs[slot1], slot2)
		elseif slot2 then
			slot0:LoadPrefab(slot1, slot3)
		end
	end
end

slot0_0.GetShowMark = function(slot0)
	for slot4, slot5 in ipairs(slot0_0.DisplayOrder) do
		if slot0.markSigns[slot5] then
			return slot5
		end
	end
end

slot0_0.UpdatePort = function(slot0, slot1, slot2, slot3)
	slot0:DoUpdateMark("port_" .. slot0.portCamp, slot1)
	slot0:DoUpdateMark("port_gray_" .. slot0.portCamp, not slot1)
	slot0:DoUpdateMark("port_mark", slot2)
	slot0:DoUpdateMark("port_mark_new", slot3)
end

slot0_0.UpdatePressingAward = function(slot0)
	local slot1
	slot1 = nowWorld():GetPressingAward(slot0.entrance.id)

	if slot1 then
		slot0:DoUpdateMark(pg.world_event_complete[slot1.id].map_icon, slot1.flag, slot0.tfMap)
	end
end

return slot0_0
