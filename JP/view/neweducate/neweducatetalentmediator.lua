local slot0_0
slot0_0 = class("NewEducateTalentMediator", import("view.newEducate.base.NewEducateContextMediator"))
slot0_0.ON_REFRESH_TALENT = "NewEducateTalentMediator:ON_REFRESH_TALENT"
slot0_0.ON_SELECT_TALENT = "NewEducateTalentMediator:ON_SELECT_TALENT"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_REFRESH_TALENT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_REFRESH_TALENT, {
			id = slot0_1.contextData.char.id,
			talentId = slot1,
			idx = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_TALENT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_SEL_TALENT, {
			id = slot0_1.contextData.char.id,
			talentId = slot1,
			idx = slot2
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.NEW_EDUCATE_REFRESH_TALENT_DONE,
		GAME.NEW_EDUCATE_SEL_TALENT_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.NEW_EDUCATE_REFRESH_TALENT_DONE then
		slot0.viewComponent:OnRefreshTalent(slot3.idx, slot3.newId)
	elseif slot2 == GAME.NEW_EDUCATE_SEL_TALENT_DONE then
		slot0.viewComponent:OnSelectedDone(slot3)
	end
end

return slot0_0
