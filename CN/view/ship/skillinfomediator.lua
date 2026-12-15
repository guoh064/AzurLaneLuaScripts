local slot0_0
slot0_0 = class("SkillInfoMediator", import("..base.ContextMediator"))
slot0_0.WARP_TO_TACTIC = "SkillInfoMediator:WARP_TO_TACTIC"
slot0_0.WARP_TO_META_TACTICS = "SkillInfoMediator:WARP_TO_METATASK"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.WARP_TO_TACTIC, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		slot1 = getProxy(NavalAcademyProxy)
		slot2 = slot1:getStudents()
		slot3 = 0
		slot4 = 0
		slot5 = slot1.MAX_SKILL_CLASS_NUM

		for slot9 = 1, slot5 do
			if slot2[slot9] then
				slot3 = slot3 + 1
			else
				slot4 = slot9

				break
			end
		end

		if slot1:getSkillClassNum() <= slot3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_lesson_full"))
			slot0_1.viewComponent:close()

			return
		end

		if table.getCount(getProxy(BagProxy):getItemsByType(Item.LESSON_TYPE) or {}) <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_no_lesson"))
			slot0_1.viewComponent:close()

			return
		end

		for slot12, slot13 in pairs(slot2) do
			if slot13.shipId == slot0_1.contextData.shipId then
				pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_lesson_repeated"))
				slot0_1.viewComponent:close()

				return
			end
		end

		slot0_1.viewComponent:close()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.NAVALACADEMYSCENE, {
			warp = NavalAcademyScene.WARP_TO_TACTIC,
			shipToLesson = {
				shipId = slot0_1.contextData.shipId,
				skillIndex = slot0_1.contextData.index,
				index = slot4
			}
		})
	end)
	slot0_1:bind(slot0_0.WARP_TO_META_TACTICS, function (slot0, slot1)
		slot0_1.viewComponent:close()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER, {
			autoOpenTactics = true,
			autoOpenShipConfigID = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
