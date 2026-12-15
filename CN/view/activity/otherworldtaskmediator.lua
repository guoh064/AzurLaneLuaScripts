local slot0_0
slot0_0 = class("OtherWorldTaskMediator", import("..base.ContextMediator"))
slot0_0.SUBMIT_TASK_ALL = "activity submit task all"
slot0_0.SUBMIT_TASK = "activity submit task "
slot0_0.TASK_GO = "activity task go "
slot0_0.SHOW_DETAIL = "activity task show detail"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SUBMIT_TASK_ALL, function (slot0, slot1_2)
		local slot2
		slot2 = slot0_1

		slot2:checkActStory(slot1_2.activityId, slot1_2.ids, function ()
			slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
				act_id = slot1_2.activityId,
				task_ids = slot1_2.ids
			})
		end)
	end)
	slot0_1:bind(slot0_0.SUBMIT_TASK, function (slot0, slot1_2)
		local slot2
		slot2 = slot0_1

		slot2:checkActStory(slot1_2.activityId, {
			slot1_2.id
		}, function ()
			slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
				act_id = slot1_2.activityId,
				task_ids = {
					slot1_2.id
				}
			})
		end)
	end)
	slot0_1:bind(slot0_0.TASK_GO, function (slot0, slot1)
		local slot2, slot3
		slot0_1.viewComponent:closeView()

		slot2 = slot1.taskVO:getConfig("scene")

		if slot2[1] == SCENE.OTHERWORLD_MAP then
			slot3 = pg.SceneAnimMgr.GetInstance()

			slot3:OtherWorldCoverGoScene(SCENE.OTHERWORLD_MAP, {
				mode = slot2[2].mode
			})
		else
			slot0_1:sendNotification(GAME.TASK_GO, {
				taskVO = slot1.taskVO
			})
		end
	end)
	slot0_1:bind(slot0_0.SHOW_DETAIL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = AtelierMaterialDetailMediator,
			viewComponent = AtelierMaterialDetailLayer,
			data = {
				material = slot1
			}
		}))
	end)
end

slot0_0.checkActStory = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot5, slot6, slot12
	slot4 = pg.activity_template[slot1].config_client.task_story

	if not slot4 then
		slot3_1()

		return
	end

	slot5 = {}

	for slot9, slot10 in ipairs(slot4) do
		local slot11_1
		slot11_1 = slot10[1]
		slot12 = slot10[2]

		if table.contains(slot2, slot11_1) then
			table.insert(slot5, slot12)
		end
	end

	slot6 = {}

	for slot10, slot11_1 in ipairs(slot5) do
		table.insert(slot6, function (slot0)
			pg.NewStoryMgr.GetInstance():Play(slot11_1, slot0, true)
		end)
	end

	seriesAsync(slot6, function ()
		slot3_1()
	end)
end

slot0_0.onUIAvalible = function(slot0)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		GAME.ZERO_HOUR_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		if #slot3.awards > 0 then
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		end

		if slot3.callback then
			-- Nothing
		end

		slot0.viewComponent:updateTask(true)
	elseif slot2 == GAME.ZERO_HOUR_OP_DONE then
		slot0.viewComponent:updateTask(true)
	end
end

return slot0_0
