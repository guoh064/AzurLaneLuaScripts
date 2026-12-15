local slot0_0
slot0_0 = class("NewNavalTacticsMediator", import("...base.ContextMediator"))
slot0_0.ON_SKILL = "NewNavalTacticsMediator:ON_SKILL"
slot0_0.ON_SHOPPING = "NewNavalTacticsMediator:ON_SHOPPING"
slot0_0.ON_SELECT_SHIP = "NewNavalTacticsMediator:ON_SELECT_SHIP"
slot0_0.ON_START = "NewNavalTacticsMediator:ON_START"
slot0_0.ON_CANCEL = "NewNavalTacticsMediator:ON_CANCEL"
slot0_0.ON_FINISH_ONE_ANIM = "NewNavalTacticsMediator:ON_FINISH_ONE_ANIM"
slot0_0.ON_CANCEL_ADD_STUDENT = "NewNavalTacticsMediator:ON_CANCEL_ADD_STUDENT"
slot0_0.ON_QUICK_FINISH = "NavalTacticsMediator:ON_QUICK_FINISH"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CANCEL_ADD_STUDENT, function (slot0)
		slot0_1:sendNotification(slot0_0.ON_CANCEL_ADD_STUDENT)
	end)
	slot0_1:bind(slot0_0.ON_SELECT_SHIP, function (slot0, slot1)
		slot0_1:SelectShip(slot1)
	end)
	slot0_1:bind(slot0_0.ON_SKILL, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = SkillInfoMediator,
			viewComponent = NavalTacticsSkillInfoLayer,
			data = {
				skillOnShip = slot2,
				skillId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_SHOPPING, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SHOPPING, {
			count = 1,
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1)
		slot0_1:sendNotification(GAME.START_TO_LEARN_TACTICS, slot1)
	end)

	slot0_1.cancelList = {}

	slot0_1:bind(slot0_0.ON_CANCEL, function (slot0, slot1, slot2)
		if slot0_1.viewComponent:IsInAddStudentProcess() then
			table.insert(slot0_1.cancelList, {
				slot1,
				slot2
			})
		else
			slot0_1.viewComponent.finishLessonUtil:Enter(slot1, slot2)
		end
	end)
	slot0_1:bind(slot0_0.ON_QUICK_FINISH, function (slot0, slot1)
		if slot0_1.viewComponent:IsInAddStudentProcess() then
			table.insert(slot0_1.cancelList, {
				slot1,
				type
			})
		else
			slot0_1.viewComponent.finishLessonUtil:Enter(slot1, Student.CANCEL_TYPE_QUICKLY)
		end
	end)
	slot0_1.viewComponent:SetStudents(getProxy(NavalAcademyProxy):RawGetStudentList())
end

slot0_0.SelectShip = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	for slot7, slot8 in pairs(getProxy(NavalAcademyProxy):RawGetStudentList()) do
		table.insert(slot2, slot8.shipId)
	end

	slot0_1:addSubLayers(Context.New({
		viewComponent = NavTacticsDockyardScene,
		mediator = DockyardMediator,
		data = {
			selectedMax = 1,
			prevPage = "NewNavalTacticsMediator",
			ignoredIds = slot2,
			hideTagFlags = ShipStatus.TAG_HIDE_TACTICES,
			onShip = function (slot0, slot1, slot2)
				if not slot0 then
					return false
				end

				slot3, slot4 = ShipStatus.ShipStatusCheck("inTactics", slot0, slot1)

				if not slot3 then
					return slot3, slot4
				end

				return true
			end,
			onSelected = function (slot0)
				local slot1
				slot1 = slot0[1]

				if not slot1 then
					return
				end

				if getProxy(BayProxy):RawGetShipById(slot1):isMetaShip() then
					slot0_1.contextData.metaShipID = slot1

					slot0_1.viewComponent:Init()

					return
				end

				slot0_1.contextData.shipToLesson = {
					shipId = slot1,
					index = slot1_1
				}

				slot0_1.viewComponent:Init()
			end
		}
	}))
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		NavalAcademyProxy.SKILL_CLASS_POS_UPDATED,
		GAME.START_TO_LEARN_TACTICS_DONE,
		GAME.CANCEL_LEARN_TACTICS_DONE,
		slot0_0.ON_FINISH_ONE_ANIM,
		GAME.CANCEL_LEARN_TACTICS,
		slot0_0.ON_CANCEL_ADD_STUDENT,
		GAME.TACTICS_META_UNLOCK_SKILL_DONE,
		GAME.TACTICS_META_SWITCH_SKILL_DONE,
		GAME.QUICK_FINISH_LEARN_TACTICS_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == NavalAcademyProxy.SKILL_CLASS_POS_UPDATED then
		slot0.viewComponent:OnUnlockSlot()
	elseif slot2 == GAME.START_TO_LEARN_TACTICS_DONE then
		slot0.viewComponent:OnAddStudent()
		slot0.viewComponent:ResendCancelOp(slot0.cancelList)

		slot0.cancelList = {}
	elseif slot2 == slot0_0.ON_CANCEL_ADD_STUDENT then
		slot0.viewComponent:ResendCancelOp(slot0.cancelList)

		slot0.cancelList = {}
	elseif slot2 == GAME.CANCEL_LEARN_TACTICS_DONE then
		slot0.viewComponent.finishLessonUtil:WaitForFinish(slot3.id, slot3.shipId, slot3.totalExp, ShipSkill.New(slot3.oldSkill), ShipSkill.New(slot3.newSkill))
	elseif slot2 == GAME.CANCEL_LEARN_TACTICS then
		slot0.viewComponent:BlockEvents()
	elseif slot2 == slot0_0.ON_FINISH_ONE_ANIM then
		slot0.viewComponent:UnblockEvents()
		slot0.viewComponent:OnExitStudent()
	elseif slot2 == GAME.TACTICS_META_UNLOCK_SKILL_DONE then
		slot0.viewComponent:OnUpdateMetaSkillPanel(slot3.metaShipID)
	elseif slot2 == GAME.TACTICS_META_SWITCH_SKILL_DONE then
		slot0.viewComponent:OnUpdateMetaSkillPanel(slot3.metaShipID)
	elseif slot2 == GAME.QUICK_FINISH_LEARN_TACTICS_DONE then
		slot0.viewComponent:BlockEvents()
		slot0.viewComponent:OnUpdateQuickFinishPanel()
	end
end

return slot0_0
