local slot0_0
slot0_0 = class("EducateMediator", import(".base.EducateContextMediator"))
slot0_0.ON_DEFAULT_TARGET_SET = "EducateMediator:ON_DEFAULT_TARGET_SET"
slot0_0.ON_UPGRADE_FAVOR = "EducateMediator:ON_UPGRADE_FAVOR"
slot0_0.ON_SPECIAL_EVENT_TRIGGER = "EducateMediator:ON_SPECIAL_EVENT_TRIGGER"
slot0_0.ON_EVENT_TRIGGER = "EducateMediator:ON_EVENT_TRIGGER"
slot0_0.ON_GET_EVENT = "EducateMediator:ON_GET_EVENT"
slot0_0.ON_EXECTUE_PLANS = "EducateMediator:ON_EXECTUE_PLANS"
slot0_0.ON_ENDING_TRIGGER = "EducateMediator:ON_ENDING_TRIGGER"
slot0_0.ON_GAME_RESET = "EducateMediator:ON_GAME_RESET"
slot0_0.ENTER_VIRTUAL_STAGE = "EducateMediator.ENTER_VIRTUAL_STAGE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_DEFAULT_TARGET_SET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_SET_TARGET, {
			id = slot1.id,
			callback = slot1.callback
		})
	end)
	slot0_1:bind(slot0_0.ON_UPGRADE_FAVOR, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_UPGRADE_FAVOR, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SPECIAL_EVENT_TRIGGER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_TRIGGER_SPEC_EVENT, {
			eventId = slot1.id,
			callback = slot1.callback
		})
	end)
	slot0_1:bind(slot0_0.ON_EVENT_TRIGGER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_TRIGGER_EVENT, {
			eventId = slot1.id,
			callback = slot1.callback
		})
	end)
	slot0_1:bind(slot0_0.ON_GET_EVENT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_GET_EVENTS, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_EXECTUE_PLANS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_EXECUTE_PLANS, {
			callback = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_ENDING_TRIGGER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = EducateSelEndingMediator,
			viewComponent = EducateSelEndingLayer
		}))
	end)
	slot0_1:bind(slot0_0.ON_GAME_RESET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_RESET)
	end)
	slot0_1:bind(slot0_0.ENTER_VIRTUAL_STAGE, function (slot0, slot1)
		slot0_1.viewComponent:updateResPanel()
		slot0_1.viewComponent:updatePaintingUI()
		slot0_1.viewComponent:updateArchivePanel()
		slot0_1.viewComponent:PlayBGM()
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		EducateProxy.RESOURCE_UPDATED,
		EducateProxy.ATTR_UPDATED,
		EducateProxy.TIEM_UPDATED,
		EducateProxy.TIME_WEEKDAY_UPDATED,
		EducateProxy.BUFF_ADDED,
		EducateTaskProxy.TASK_UPDATED,
		GAME.EDUCATE_UPGRADE_FAVOR_DONE,
		GAME.EDUCATE_TRIGGER_SPEC_EVENT_DONE,
		GAME.EDUCATE_TRIGGER_EVENT_DONE,
		GAME.EDUCATE_SET_TARGET_DONE,
		GAME.EDUCATE_TRIGGER_END_DONE,
		GAME.EDUCATE_RESET_DONE,
		GAME.EDUCATE_REFRESH_DONE,
		GAME.EDUCATE_EXECUTE_PLANS_DONE,
		GAME.EDUCATE_SUBMIT_TASK_DONE,
		GAME.EDUCATE_GET_TARGET_AWARD_DONE,
		EducateProxy.GUIDE_CHECK,
		EducateProxy.MAIN_SCENE_ADD_LAYER,
		EducateProxy.POLAROID_ADDED,
		EducateProxy.MEMORY_ADDED,
		EducateTaskProxy.TASK_ADDED,
		EducateTaskProxy.TASK_REMOVED,
		EducateProxy.CLEAR_NEW_TIP
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == EducateProxy.RESOURCE_UPDATED then
		slot0_1.viewComponent:updateResPanel()
		slot0_1.viewComponent:updateTargetPanel()
	elseif slot2 == EducateProxy.ATTR_UPDATED then
		slot0_1.viewComponent:updateArchivePanel()
		slot0_1.viewComponent:updateTargetPanel()
	elseif slot2 == EducateProxy.TIEM_UPDATED then
		slot0_1.viewComponent:updateDatePanel()
		slot0_1.viewComponent:updateTargetPanel()
		slot0_1.viewComponent:updatePaintingData()
	elseif slot2 == EducateProxy.TIME_WEEKDAY_UPDATED then
		slot0_1.viewComponent:updateWeekDay(slot3_1.weekDay)
	elseif slot2 == EducateProxy.BUFF_ADDED then
		slot0_1.viewComponent:updateArchivePanel()

		if not pg.NewStoryMgr.GetInstance():IsPlayed("tb_10") then
			slot0_1.viewComponent:showArchivePanel()
		end

		slot0_1.viewComponent:OnCheckGuide()
	elseif slot2 == EducateTaskProxy.TASK_UPDATED then
		slot0_1.viewComponent:updateTargetPanel()
	elseif slot2 == GAME.EDUCATE_UPGRADE_FAVOR_DONE then
		slot0_1.viewComponent:ShowFavorUpgrade(slot3_1.drops, slot3_1.performs, slot3_1.cb)
	elseif slot2 == GAME.EDUCATE_TRIGGER_SPEC_EVENT_DONE then
		if slot3_1.type == EducateSpecialEvent.TYPE_BUBBLE_MIND or slot3_1.type == EducateSpecialEvent.TYPE_BUBBLE_DISCOUNT then
			slot0_1.viewComponent:ShowSpecialEvent(slot3_1.id, slot3_1.drops, slot3_1.cb)
		end
	elseif slot2 == GAME.EDUCATE_TRIGGER_EVENT_DONE then
		if pg.child_event[slot3_1.id].type == EducateEvent.TYPE_BUBBLE then
			slot0_1.viewComponent:ShowEvent(slot3_1.id, slot3_1.drops, slot3_1.cb)
		end
	elseif slot2 == GAME.EDUCATE_SET_TARGET_DONE then
		slot0_1:addSubLayers(Context.New({
			mediator = EducateTargetMediator,
			viewComponent = EducateTargetLayer
		}))
		slot0_1.viewComponent:updateBottomPanel()
		slot0_1.viewComponent:updateDatePanel()
		slot0_1.viewComponent:updateTargetPanel()
		slot0_1.viewComponent:updateMindTip()
		slot0_1.viewComponent:OnCheckGuide()
	elseif slot2 == GAME.EDUCATE_TRIGGER_END_DONE then
		slot0_1.viewComponent:updateBottomPanel()
		slot0_1.viewComponent:updateDatePanel()
		slot0_1.viewComponent:updateTargetPanel()
		slot0_1.viewComponent:updateMindTip()
		slot0_1.viewComponent:OnCheckGuide()
	elseif slot2 == GAME.EDUCATE_RESET_DONE or slot2 == GAME.EDUCATE_REFRESH_DONE then
		slot0_1.viewComponent:emit(EducateBaseUI.EDUCATE_CHANGE_SCENE, SCENE.EDUCATE)
	elseif slot2 == GAME.EDUCATE_EXECUTE_PLANS_DONE then
		slot0_1:playPlansPerform(slot3_1.isSkip, slot3_1.isSkipEvent, slot3_1)
	elseif slot2 == GAME.EDUCATE_SUBMIT_TASK_DONE then
		slot0_1.viewComponent:updateTargetPanel()
		slot0_1.viewComponent:updateMindTip()
	elseif slot2 == GAME.EDUCATE_GET_TARGET_AWARD_DONE then
		slot0_1.viewComponent:updateTargetPanel()
	elseif slot2 == EducateProxy.GUIDE_CHECK then
		if slot3_1.view == slot0_1.viewComponent.__cname then
			slot4 = slot0_1.viewComponent

			slot4:OnCheckGuide(function ()
				if slot3_1.popActivityWindow == true and getProxy(EducateProxy):IsFirstGame() == 1 then
					slot0_1:addSubLayers(Context.New({
						mediator = CultivatingPlantMediator,
						viewComponent = CultivatingPlantScene,
						data = {
							id = getProxy(EducateProxy):GetCharData().id
						}
					}))
				end
			end)
		end
	elseif slot2 == EducateProxy.MAIN_SCENE_ADD_LAYER then
		slot0_1:addSubLayers(slot3_1)
	elseif slot2 == EducateProxy.POLAROID_ADDED or slot2 == EducateProxy.MEMORY_ADDED then
		slot0_1.viewComponent:updateBookNewTip()
	elseif slot2 == EducateTaskProxy.TASK_ADDED or slot2 == EducateTaskProxy.TASK_REMOVED then
		slot0_1.viewComponent:updateMindNewTip()
		slot0_1.viewComponent:updateTargetPanel()
	elseif slot2 == EducateProxy.CLEAR_NEW_TIP then
		if slot3_1.index == EducateTipHelper.NEW_MEMORY or slot3_1.index == EducateTipHelper.NEW_POLAROID then
			slot0_1.viewComponent:updateBookNewTip()
		elseif slot3_1.index == EducateTipHelper.NEW_MIND_TASK then
			slot0_1.viewComponent:updateMindNewTip()
		end
	end
end

slot0_0.playPlansPerform = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = {}

	table.insert(slot4, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = EducateCalendarLayer,
			mediator = EducateCalendarMediator,
			data = {
				onExit = slot0
			}
		}))
	end)

	if not slot1_1 or not slot2_1 then
		table.insert(slot4, function (slot0)
			slot0_1:addSubLayers(Context.New({
				viewComponent = EducateSchedulePerformLayer,
				mediator = EducateSchedulePerformMediator,
				data = {
					gridData = slot3_1.gridData,
					plan_results = slot3_1.plan_results,
					events = slot3_1.events,
					skip = slot1_1,
					skipEvent = slot2_1,
					onExit = slot0
				}
			}))
		end)
	end

	table.insert(slot4, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = EducateScheduleResultLayer,
			mediator = EducateScheduleResultMediator,
			data = {
				plan_results = slot3_1.plan_results,
				onExit = slot0
			}
		}))
	end)
	seriesAsync(slot4, function ()
		slot0_1.viewComponent:FlushView()
	end)
end

return slot0_0
