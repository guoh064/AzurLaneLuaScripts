local slot0_0
slot0_0 = class("ClassMediator", import("...base.ContextMediator"))
slot0_0.UPGRADE_FIELD = "ClassMediator:UPGRADE_FIELD"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.UPGRADE_FIELD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SHOPPING, {
			count = 1,
			id = slot1
		})
	end)
	slot0_1.viewComponent:SetCourse(getProxy(NavalAcademyProxy):getCourse())
	slot0_1.viewComponent:SetStudents(getProxy(CollectionProxy):getGroups())
	slot0_1.viewComponent:SetClass(getProxy(NavalAcademyProxy):GetClassVO())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		NavalAcademyProxy.RESOURCE_UPGRADE_DONE,
		NavalAcademyProxy.RESOURCE_UPGRADE,
		NavalAcademyProxy.COURSE_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == NavalAcademyProxy.RESOURCE_UPGRADE_DONE then
		slot4 = slot3.field

		if isa(slot4, ClassResourceField) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("main_navalAcademyScene_class_upgrade_complete", pg.navalacademy_data_template[1].name, slot3.value, slot3.rate, slot3.exp))
		end

		slot0.viewComponent:OnUpdateResField(slot4)
	elseif slot2 == NavalAcademyProxy.RESOURCE_UPGRADE then
		slot0.viewComponent:OnUpdateResField(slot3.resVO)
	elseif slot2 == NavalAcademyProxy.COURSE_UPDATED then
		slot0.viewComponent:SetCourse(getProxy(NavalAcademyProxy):getCourse())
		slot0.viewComponent:InitClassInfo()
	end
end

return slot0_0
