local slot0_0
slot0_0 = class("ReversePacmanInterviewMediator", import("view.base.ContextMediator"))
slot0_0.CMD_HIRE = "ReversePacmanInterviewMediator::CMD_HIRE"

slot0_0.register = function(slot0_1)
	local slot2_1
	slot2_1 = ReversePacmanTools.GetActivity().id

	slot0_1:bind(slot0_0.CMD_HIRE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REVERSE_PACMAN_HIRE_ROLE, {
			activityID = slot2_1,
			roleID = slot1
		})
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.REVERSE_PACMAN_HIRE_ROLE_DONE] = function (slot0, slot1)
			slot0.viewComponent:OnRoleHireSuccess(slot1:getBody())
		end,
		[STORY_EVENT.OPTION_SELECTED] = function (slot0, slot1)
			slot0.viewComponent:OnSelectedOption()
		end,
		[GAME.REVERSE_PACMAN_REFRESH_TIP] = function (slot0, slot1)
			slot0.viewComponent:RefreshBtns()
		end
	}
end

return slot0_0
