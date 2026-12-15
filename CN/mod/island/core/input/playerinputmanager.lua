local slot0_0, slot1_0
slot0_0 = class("PlayerInputManager")
slot1_0 = require("Framework.toLua.UnityEngine.Vector3")

slot0_0.Ctor = function(slot0, slot1)
	slot0.inputController = IslandCameraMgr.instance.gameObject:GetComponent(typeof(InputController))
	slot0.controller = slot1
	slot0.inputCommandQueue = {}
	slot0.isInit = false
end

slot0_0.IsInit = function(slot0)
	return slot0.isInit
end

slot0_0.Init = function(slot0_1)
	local slot1_1
	slot0_1.isInit = true
	slot1_1 = slot0_1.controller

	slot0_0.UpdateMoveFunc = function(slot0)
		local slot1_2, slot2_2
		slot1_2 = slot1_0(slot0.x, 0, slot0.y)

		slot1_1:NotifiyCore(ISLAND_EVT.MOVE_PLAYER_BEFORE)

		slot2_2 = slot0.magnitude

		table.insert(slot0_1.inputCommandQueue, {
			Execute = function ()
				slot1_1:NotifiyCore(ISLAND_EVT.MOVE_PLAYER, {
					targetDir = slot1_2,
					force = slot2_2
				})
			end
		})
	end

	slot0_1.inputController:AddUpdateMoveFunc(slot0_0.UpdateMoveFunc)

	slot0_0.CancelMoveFunc = function(slot0)
		table.insert(slot0_1.inputCommandQueue, {
			Execute = function ()
				slot1_1:NotifiyCore(ISLAND_EVT.STOP_MOVE_PLAYER)
			end
		})
	end

	slot0_1.inputController:AddCancelMoveFunc(slot0_0.CancelMoveFunc)

	slot0_0.UpdateJumpFunc = function(slot0)
		table.insert(slot0_1.inputCommandQueue, {
			Execute = function ()
				slot1_1:NotifiyCore(ISLAND_EVT.JUMP_PLAYER)
			end
		})
	end

	slot0_1.inputController:AddUpdateJumpFunc(slot0_0.UpdateJumpFunc)

	slot0_0.UpdateSprintFuc = function(slot0)
		table.insert(slot0_1.inputCommandQueue, {
			Execute = function ()
				slot1_1:NotifiyCore(ISLAND_EVT.SPRINT_PLAYER)
			end
		})
	end

	slot0_1.inputController:AddUpdateSprintFunc(slot0_0.UpdateSprintFuc)

	slot0_0.CancelSprintFuc = function(slot0)
		table.insert(slot0_1.inputCommandQueue, {
			Execute = function ()
				slot1_1:NotifiyCore(ISLAND_EVT.STOP_SPRINT_PLAYER)
			end
		})
	end

	slot0_1.inputController:AddCancelSprintFunc(slot0_0.CancelSprintFuc)
end

slot0_0.Update = function(slot0)
	if not slot0.isInit then
		return
	end

	if #slot0.inputCommandQueue == 0 then
		return
	end

	while #slot0.inputCommandQueue > 0 do
		slot1 = slot0.inputCommandQueue[1]

		table.remove(slot0.inputCommandQueue, 1)

		if not slot0.disablePlayerHandle then
			slot1:Execute()
		end
	end
end

slot0_0.Dispose = function(slot0)
	if not slot0.isInit then
		return
	end

	slot0.inputController:RemoveUpdateMoveFunc(slot0_0.UpdateMoveFunc)
	slot0.inputController:RemoveCancelMoveFunc(slot0_0.CancelMoveFunc)
	slot0.inputController:RemoveUpdateJumpFunc(slot0_0.UpdateJumpFunc)
	slot0.inputController:RemoveUpdateSprintFunc(slot0_0.UpdateSprintFuc)
	slot0.inputController:RemoveCancelSprintFunc(slot0_0.CancelSprintFuc)

	slot0.inputController = nil
end

slot0_0.UpdataWorkStateFunc = function(slot0_1, slot1_1, slot2_1)
	table.insert(slot0_1.inputCommandQueue, {
		Execute = function ()
			slot0_1.controller:NotifiyCore(ISLAND_EVT.SET_PLAYER_WORK, slot1_1, slot2_1)
		end
	})
end

slot0_0.DisablePlayerHandle = function(slot0)
	slot0.disablePlayerHandle = true
end

slot0_0.EnablePlayerHandle = function(slot0)
	slot0.disablePlayerHandle = false
end

slot0_0.DisableInput = function(slot0)
	while #slot0.inputCommandQueue > 0 do
		table.remove(slot0.inputCommandQueue, 1)
	end

	slot0.inputController:DisablePlayerAllOp()
end

slot0_0.EnableInput = function(slot0)
	slot0.inputController:EnablePlayerAllOp()
end

return slot0_0
