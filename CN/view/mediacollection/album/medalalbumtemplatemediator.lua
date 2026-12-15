local slot0_0
slot0_0 = class("MedalAlbumTemplateMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_GO = "ON_TASK_GO"
slot0_0.ON_TASK_SUBMIT = "ON_TASK_SUBMIT"

slot0_0.register = function(slot0)
	slot0:BindEvent()
	slot0.viewComponent:SetMedalGroupData(getProxy(PlayerProxy):getRawData():getActivityMedalGroup())

	if slot0:GetContext().parent.mediator.__cname == "WorldMediaCollectionMediator" then
		slot0.viewComponent:ShowPageBtn(true)
	else
		slot0.viewComponent:ShowPageBtn(false)
	end
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1_2, slot2_2)
		seriesAsync({
			function (slot0)
				local slot5
				slot0_1.awardIndex = 0
				slot0_1.showAwards = {}
				slot5 = slot1_2

				slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
					act_id = slot5:getActId(),
					task_ids = {
						slot1_2.id
					},
					callback = slot0
				})
			end
		}, function ()
			slot0_1.viewComponent:SetMedalGroupData(getProxy(PlayerProxy):getRawData():getActivityMedalGroup())
			slot0_1.viewComponent:UpdateView()
			existCall(slot2_2)
		end)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_ACTIVITY_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		if getProxy(ContextProxy):getCurrentContext().mediator.__cname == "WorldMediaCollectionMediator" then
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		end

		slot0.viewComponent:FlushTaskPanel()
	end
end

return slot0_0
