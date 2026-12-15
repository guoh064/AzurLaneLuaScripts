slot0 = class("NewNavalTacticsFinishLessonUtil")

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.studentsPage = slot1
	slot0.selLessonPage = slot2
	slot0.selSkillPage = slot3
	slot0.queue = {}
end

slot0.Enter = function(slot0, slot1_1, slot2)
	if _.any(slot0.queue, function (slot0)
		return slot0[1] == slot1_1
	end) then
		return
	end

	table.insert(slot0.queue, {
		slot1_1,
		slot2
	})

	if #slot0.queue == 1 then
		slot0:Excute()
	end
end

slot0.Excute = function(slot0)
	local slot1
	slot1 = slot0.queue[1]

	if slot1[2] == Student.CANCEL_TYPE_QUICKLY then
		pg.m02:sendNotification(GAME.QUICK_FINISH_LEARN_TACTICS, {
			shipId = slot1[1]
		})
	else
		pg.m02:sendNotification(GAME.CANCEL_LEARN_TACTICS, {
			shipId = slot1[1],
			type = slot1[2]
		})
	end
end

slot0.NextOne = function(slot0)
	table.remove(slot0.queue, 1)
	pg.m02:sendNotification(NewNavalTacticsMediator.ON_FINISH_ONE_ANIM)

	if #slot0.queue > 0 then
		slot0:Excute()
	end
end

slot0.IsWorking = function(slot0)
	return #slot0.queue > 0
end

slot0.WaitForFinish = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1)
	local slot7
	slot7 = slot0_1.studentsPage
	slot7 = slot7:GetCard(slot1_1)

	slot7:RemoveTimer()
	slot0_1:DoAnimtion(slot7, slot3_1, slot4_1, slot5_1, function ()
		slot0_1:DisplayResult(slot1_1, slot3_1, slot2_1, slot4_1, slot5_1)
	end)
end

slot0.DisplayResult = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9
	slot6 = ""
	slot7 = getProxy(BayProxy):RawGetShipById(slot3)
	slot8 = slot7:getName()
	slot9 = slot4:GetName()
	slot6 = slot4.level < slot5.level and i18n("tactics_end_to_learn", slot8, slot9, slot2) .. i18n("tactics_skill_level_up", slot4.level, slot5.level) or i18n("tactics_end_to_learn", slot8, slot9, slot2)

	if slot5:IsMaxLevel() then
		slot0:HandleMaxLevel(slot1, slot7, slot6, slot8, slot9, slot2)
	else
		slot0:WhetherToContinue(slot6, slot1, slot7, slot4.id)
	end
end

slot0.HandleMaxLevel = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5, slot6)
	local slot8
	if _.all(slot2_1:getSkillList(), function (slot0)
		return ShipSkill.New(slot2_1.skills[slot0]):IsMaxLevel()
	end) then
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			modal = true,
			hideNo = true,
			hideClose = true,
			content = slot3,
			onYes = function ()
				slot0_1:NextOne()
			end
		})
	else
		slot0_1:WhetherToContinueForOtherSkill(slot1, slot2_1, slot4, slot5, slot6)
	end
end

slot0.WhetherToContinueForOtherSkill = function(slot0_1, slot1_1, slot2_1, slot3, slot4, slot5)
	local slot7
	slot7 = pg.MsgboxMgr.GetInstance()

	slot7:ShowMsgBox({
		modal = true,
		hideClose = true,
		content = i18n("tactics_end_to_learn", slot3, slot4, slot5) .. i18n("tactics_continue_to_learn_other_skill"),
		onYes = function ()
			if slot0_1:ExistBook() then
				slot0_1:ContinuousLearningForOtherSkill(slot1_1, slot2_1)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_no_lesson"))
				slot0_1:NextOne()
			end
		end,
		onNo = function ()
			slot0_1:NextOne()
		end
	})
end

slot0.ContinuousLearningForOtherSkill = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = Student.New({
		id = slot1,
		ship_id = slot2.id
	})

	slot0_1.selSkillPage:SetCancelCallback(function ()
		slot0_1:NextOne()
	end)
	slot0_1.selLessonPage:SetHideCallback(function ()
		slot0_1:NextOne()
	end)
	slot0_1.selSkillPage:ExecuteAction("Show", slot3)
end

slot0.WhetherToContinue = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = pg.MsgboxMgr.GetInstance()

	slot5:ShowMsgBox({
		modal = true,
		hideClose = true,
		content = slot1 .. i18n("tactics_continue_to_learn"),
		onYes = function ()
			if slot0_1:ExistBook() then
				slot0_1:ContinuousLearning(slot2_1, slot3_1, slot4_1)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_no_lesson"))
				slot0_1:NextOne()
			end
		end,
		onNo = function ()
			slot0_1:NextOne()
		end
	})
end

slot0.ExistBook = function(slot0)
	return #getProxy(BagProxy):getItemsByType(Item.LESSON_TYPE) > 0
end

slot0.ContinuousLearning = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot6, slot8
	slot4 = Student.New({
		id = slot1,
		ship_id = slot2.id
	})
	slot8 = slot3
	slot6 = table.indexof(slot2:getSkillList(), slot8)

	assert(slot6 and slot6 > 0)
	slot4:setSkillIndex(slot6)
	slot0_1.selLessonPage:SetHideCallback(function ()
		slot0_1:NextOne()
	end)
	slot0_1.selLessonPage:ExecuteAction("Show", slot4, false)
end

slot0.DoAnimtion = function(slot0, slot1, slot2, slot3, slot4, slot5)
	if not slot1 then
		slot5()
	else
		slot1:DoAddExpAnim(slot3, slot4, slot5)
	end
end

slot0.Dispose = function(slot0)
	slot0.studentsPage = nil
	slot0.selLessonPage = nil
	slot0.selSkillPage = nil
	slot0.queue = {}
end

return slot0
