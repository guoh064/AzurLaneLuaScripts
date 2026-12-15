local slot0_0
slot0_0 = class("ClueMapMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_SUBMIT_ONESTEP = "ClueMapMediator.ON_TASK_SUBMIT_ONESTEP"
slot0_0.OPEN_SINGLE_CLUE_GROUP = "ClueMapMediator.OPEN_SINGLE_CLUE_GROUP"
slot0_0.OPEN_CLUE_BOOK = "ClueMapMediator.OPEN_CLUE_BOOK"
slot0_0.OPEN_CLUE_TASk = "ClueMapMediator.OPEN_CLUE_TASk"
slot0_0.OPEN_STAGE = "ClueMapMediator.OPEN_STAGE"
slot0_0.ON_FLEET_SELECT = "ClueMapMediator.ON_FLEET_SELECT"
slot0_0.OPEN_CLUE_JUMP = "ClueMapMediator.OPEN_CLUE_JUMP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT_ONESTEP, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot1,
			task_ids = slot2,
			callback = slot3
		})
	end)
	slot0_1:bind(slot0_0.OPEN_SINGLE_CLUE_GROUP, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			viewComponent = ClueGroupSingleView,
			mediator = ClueGroupSingleMediator,
			data = {
				clueGroupId = slot1,
				submitClueIds = slot2
			},
			onRemoved = slot3
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_CLUE_BOOK, function (slot0, slot1_2)
		slot0_1.contextData.bookOpen = true
		slot0_1.contextData.indexInfo = slot0_1.contextData.indexInfo or {}

		slot0_1:addSubLayers(Context.New({
			viewComponent = ClueBookLayer,
			mediator = ClueBookMediator,
			data = {
				indexInfo = slot0_1.contextData.indexInfo
			},
			onRemoved = function ()
				slot0_1.contextData.bookOpen = false

				existCall(slot1_2)
			end
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_CLUE_TASk, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = ClueTasksLayer,
			mediator = ClueTasksMediator,
			onRemoved = slot1
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_STAGE, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = ClueBuffSelectLayer,
			mediator = ClueBuffSelectMediator,
			data = {
				clueSingleEnemyID = slot1
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		slot0_0.ON_FLEET_SELECT,
		slot0_0.OPEN_CLUE_JUMP,
		PlayerProxy.UPDATED,
		GAME.SUBMIT_ACTIVITY_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == slot0_0.ON_FLEET_SELECT then
		slot0.viewComponent:ShowNormalFleet(slot3.singleID)
	elseif slot2 == slot0_0.OPEN_CLUE_JUMP then
		slot5 = pg.activity_clue_group[slot3.jumpID]

		slot0:addSubLayers(Context.New({
			viewComponent = ClueBuffSelectLayer,
			mediator = ClueBuffSelectMediator,
			data = {
				clueSingleEnemyID = slot5.unlock_jump[1][1],
				preSelectedBuffList = Clone(slot5.unlock_jump[2])
			}
		}))

		slot6 = pg.activity_single_enemy[slot5.unlock_jump[1][1]].type

		if slot6 == 1 or slot6 == 2 or slot6 == 3 then
			triggerToggle(slot0.viewComponent.mapsSwitch[slot6], true)
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:ShowResUI()
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot0.viewComponent:RefreshPtAndTicket()
	end
end

return slot0_0
