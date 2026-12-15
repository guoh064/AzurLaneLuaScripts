local slot0_0
slot0_0 = class("MainActToLoveBtn", import(".MainBaseActivityBtn"))

slot0_0.GetEventName = function(slot0)
	return "event_tolove"
end

slot0_0.GetActivityID = function(slot0)
	local slot1
	slot1 = checkExist(slot0.config, {
		"time"
	})

	if not slot1 then
		return nil
	end

	return slot1[1] == "default" and slot1[2] or nil
end

slot0_0.OnClick = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.TOLOVE_MINIGAME_TASK_ID)

	if slot1 == nil or slot1:isEnd() then
		pg.m02:sendNotification(GAME.LOAD_LAYERS, {
			parentContext = getProxy(ContextProxy):getCurrentContext(),
			context = Context.New({
				mediator = MedalCollectionTemplateMediator,
				viewComponent = ToLoveCollabMedalView
			})
		})
	else
		slot0_0.super.OnClick(slot0)
	end
end

slot0_0.OnInit = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.TOLOVE_MINIGAME_TASK_ID)

	if slot1 ~= nil and not slot1:isEnd() then
		setActive(slot0.tipTr.gameObject, ToLoveCollabBackHillScene.IsShowMainTip())
	else
		setActive(slot0.tipTr.gameObject, false)
	end
end

return slot0_0
