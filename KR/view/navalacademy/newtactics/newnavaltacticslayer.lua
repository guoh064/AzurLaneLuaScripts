local slot0_0
slot0_0 = class("NewNavalTacticsLayer", import("...base.BaseUI"))
slot0_0.ON_UNLOCK = "NewNavalTacticsLayer:ON_UNLOCK"
slot0_0.ON_ADD_STUDENT = "NewNavalTacticsLayer:ON_ADD_STUDENT"
slot0_0.ON_SKILL_SELECTED = "NewNavalTacticsLayer:ON_SKILL_SELECTED"
slot0_0.ON_RESEL_SKILL = "NewNavalTacticsLayer:ON_RESEL_SKILL"
slot0_0.ON_LESSON_SELECTED = "NewNavalTacticsLayer:ON_LESSON_SELECTED"
slot0_0.ON_CANCEL_ADD_STUDENT = "NewNavalTacticsLayer:ON_CANCEL_ADD_STUDENT"

slot0_0.getUIName = function(slot0)
	return "NewNavalTacticsUI"
end

slot0_0.getResource = function(slot0)
	local slot2_1
	slot2_1 = function(slot0, slot1)
		if noEmptyStr(slot1) and not table.contains(slot0, slot1) then
			table.insert(slot0, slot1)
		end
	end

	return ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/newnavaltacticsui"
	}, (function ()
		local slot1, slot2, slot4, slot5, slot6, slot10, slot0_2
		slot0_2 = {}

		slot1 = function(slot0)
			local slot1, slot2
			slot1 = ipairs
			slot2 = slot0:getSkillList() or {}

			for slot4, slot5 in slot1(slot2) do
				slot2_1(slot0_2, "skillicon/" .. ShipSkill.New(slot0.skills[slot5], slot0.id):GetIcon())
			end
		end

		slot2 = function(slot0)
			slot2_1(slot0_2, Item.getConfigData(slot0.id).icon)
		end

		slot4 = getProxy(BayProxy)
		slot5 = pairs
		slot6 = getProxy(NavalAcademyProxy):RawGetStudentList() or {}

		for slot8, slot9 in slot5(slot6) do
			slot10 = slot4:RawGetShipById(slot9.shipId)

			if slot10 then
				slot1(slot10)
				table.insertto(slot0_2, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot10:getPainting()))
				table.insert(slot0_2, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot10:rarity2bgPrint()))
			end
		end

		slot5 = pairs
		slot6 = slot4:getRawData() or {}

		for slot8, slot9 in slot5(slot6) do
			slot1(slot9)
		end

		slot5 = ipairs
		slot6 = getProxy(BagProxy):getItemsByType(Item.LESSON_TYPE) or {}

		for slot8, slot9 in slot5(slot6) do
			slot2(slot9)
		end

		slot2_1(slot0_2, "template/shipcardtpl")
		slot2_1(slot0_2, "clutter/class_painting")

		return slot0_2
	end)())
end

slot0_0.OnUnlockSlot = function(slot0)
	if slot0.studentsPage:GetLoaded() then
		slot0.studentsPage:OnUnlockSlot()
	end
end

slot0_0.OnAddStudent = function(slot0)
	if slot0.studentsPage:GetLoaded() then
		slot0.studentsPage:OnAddStudent()
	end

	if slot0.selLessonPage:GetLoaded() and slot0.selLessonPage:isShowing() then
		slot0.selLessonPage:Hide()
	end
end

slot0_0.ResendCancelOp = function(slot0, slot1)
	slot0.inAddStudentProcess = false

	for slot5, slot6 in ipairs(slot1) do
		slot0:emit(NewNavalTacticsMediator.ON_CANCEL, slot6[1], slot6[2])
	end
end

slot0_0.OnExitStudent = function(slot0)
	if slot0.studentsPage:GetLoaded() then
		slot0.studentsPage:OnExitStudent()
	end
end

slot0_0.BlockEvents = function(slot0)
	GetOrAddComponent(slot0._tf, typeof(CanvasGroup)).blocksRaycasts = false
end

slot0_0.UnblockEvents = function(slot0)
	GetOrAddComponent(slot0._tf, typeof(CanvasGroup)).blocksRaycasts = true
end

slot0_0.IsInAddStudentProcess = function(slot0)
	return slot0.inAddStudentProcess
end

slot0_0.OnUpdateMetaSkillPanel = function(slot0, slot1)
	if slot0.metaSkillPage then
		slot0.metaSkillPage:reUpdate()
	end
end

slot0_0.SetStudents = function(slot0, slot1)
	slot0.students = slot1
end

slot0_0.init = function(slot0)
	slot0.painting = slot0._tf:Find("painting"):GetComponent(typeof(Image))
	slot0.backBtn = slot0._tf:Find("adpter/frame/btnBack")
	slot0.option = slot0._tf:Find("adpter/frame/option")
	slot0.stampBtn = slot0._tf:Find("stamp")
	slot0.quickFinishPanel = slot0._tf:Find("painting/quick_finish")
	slot0.quickFinishText = slot0._tf:Find("painting/quick_finish/Text")
	slot0.studentsPage = NewNavalTacticsStudentsPage.New(slot0._tf:Find("adpter"), slot0.event)
	slot0.unlockPage = NewNavalTacticsUnlockSlotPage.New(slot0._tf, slot0.event)
	slot0.selSkillPage = NewNavalTacticsSelSkillsPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.selLessonPage = NewNavalTacticsSelLessonPage.New(slot0._tf, slot0.event)
	slot0.finishLessonUtil = NewNavalTacticsFinishLessonUtil.New(slot0.studentsPage, slot0.selLessonPage, slot0.selSkillPage)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:bind(slot0_0.ON_UNLOCK, function (slot0, slot1_2)
		slot0_1.unlockPage:ExecuteAction("Show", slot1_2, function ()
			slot0_1:emit(NewNavalTacticsMediator.ON_SHOPPING, slot1_2)
		end)
	end)
	slot0_1:bind(slot0_0.ON_ADD_STUDENT, function (slot0, slot1)
		if not getProxy(BagProxy):ExitTypeItems(Item.LESSON_TYPE) then
			if not ItemTipPanel.ShowItemTipbyID(16001, i18n("item_lack_title", i18n("ship_book"), i18n("ship_book"))) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_no_lesson"))
			end

			return
		end

		slot0_1:emit(NewNavalTacticsMediator.ON_SELECT_SHIP, slot1)
	end)
	slot0_1:bind(slot0_0.ON_SKILL_SELECTED, function (slot0, slot1)
		slot0_1.selLessonPage:ExecuteAction("Show", slot1)
		slot0_1.selSkillPage:Hide()
	end)
	slot0_1:bind(slot0_0.ON_RESEL_SKILL, function (slot0, slot1)
		slot0_1.selLessonPage:Hide()
		slot0_1.selSkillPage:Show(slot1)
	end)
	slot0_1:bind(slot0_0.ON_LESSON_SELECTED, function (slot0, slot1)
		slot0_1:AddStudentFinish(slot1)
	end)
	setActive(slot0_1.stampBtn, getProxy(TaskProxy):mingshiTouchFlagEnabled())

	if LOCK_CLICK_MINGSHI then
		setActive(slot0_1.stampBtn, false)
	end

	onButton(slot0_1, slot0_1.stampBtn, function ()
		getProxy(TaskProxy):dealMingshiTouchFlag(3)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.option, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	slot0_1:SetPainting()
	slot0_1:Init()
	slot0_1:OnUpdateQuickFinishPanel()
	slot0_1.studentsPage:ExecuteAction("Show", slot0_1.students)
end

slot0_0.Init = function(slot0)
	if slot0.contextData.shipToLesson then
		slot0.inAddStudentProcess = true

		slot0:AddStudent(slot0.contextData.shipToLesson.shipId, slot0.contextData.shipToLesson.index, slot0.contextData.shipToLesson.skillIndex)

		slot0.contextData.shipToLesson = nil
	elseif slot0.contextData.metaShipID then
		slot0.inAddStudentProcess = true

		slot0:ShowMetaShipSkill(slot0.contextData.metaShipID)

		slot0.contextData.metaShipID = nil
	end
end

slot0_0.OnUpdateQuickFinishPanel = function(slot0)
	local slot1
	slot1 = getProxy(NavalAcademyProxy):getDailyFinishCnt()

	setActive(slot0.quickFinishPanel, slot1 > 0)
	setText(slot0.quickFinishText, i18n("skill_learn_tip", slot1))
end

slot0_0.SetPainting = function(slot0_1)
	local slot1
	slot1 = ResourceMgr.Inst

	slot1:getAssetAsync("Clutter/class_painting", "", typeof(Sprite), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot0_1.painting.sprite = slot0

		slot0_1.painting:SetNativeSize()
	end), true, true)
end

slot0_0.ShowMetaShipSkill = function(slot0_1, slot1)
	local slot2
	slot0_1.metaSkillPage = NavalTacticsMetaSkillsView.New(slot0_1._tf, slot0_1.event)
	slot2 = slot0_1.metaSkillPage

	slot2:Reset()

	slot2 = slot0_1.metaSkillPage

	slot2:Load()

	slot2 = slot0_1.metaSkillPage

	slot2:setData(slot1, function ()
		slot0_1.inAddStudentProcess = false

		slot0_1.metaSkillPage:Destroy()

		slot0_1.metaSkillPage = nil
	end)
end

slot0_0.AddStudent = function(slot0, slot1, slot2, slot3)
	slot0.selSkillPage:ExecuteAction("Show", Student.New({
		id = slot2,
		ship_id = slot1
	}), slot3)
end

slot0_0.AddStudentFinish = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(BayProxy):RawGetShipById(slot1_1.shipId)

	if slot2_1:isActivityNpc() then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("npc_learn_skill_tip"),
			onYes = function ()
				slot0_1:StartLesson(slot1_1, slot2_1)
			end
		})
	else
		slot0_1:StartLesson(slot1_1, slot2_1)
	end
end

slot0_0.StartLesson = function(slot0_1, slot1_1, slot2_1)
	local slot8, slot6_1
	slot6_1 = ShipSkill.New(slot2_1.skills[slot1_1:getSkillId(slot2_1)], slot2_1.id)
	slot8 = pg.MsgboxMgr.GetInstance()

	slot8:ShowMsgBox({
		content = i18n("tactics_lesson_start_tip", Item.getConfigData(slot1_1.lessonId).name, slot2_1:getName(), slot6_1:GetName()),
		onYes = function ()
			if slot6_1:IsMaxLevel() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_max_level"))

				return
			end

			slot0_1:emit(NewNavalTacticsMediator.ON_START, {
				shipId = slot1_1.shipId,
				skillPos = slot1_1:getSkillId(slot2_1),
				lessonId = slot1_1.lessonId,
				roomId = slot1_1.id
			})
		end
	})
end

slot0_0.onBackPressed = function(slot0)
	if slot0.finishLessonUtil:IsWorking() then
		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.studentsPage then
		slot0.studentsPage:Destroy()

		slot0.studentsPage = nil
	end

	if slot0.unlockPage then
		slot0.unlockPage:Destroy()

		slot0.unlockPage = nil
	end

	if slot0.selSkillPage then
		slot0.selSkillPage:Destroy()

		slot0.selSkillPage = nil
	end

	if slot0.selLessonPage then
		slot0.selLessonPage:Destroy()

		slot0.selLessonPage = nil
	end

	if slot0.finishLessonUtil then
		slot0.finishLessonUtil:Dispose()

		slot0.finishLessonUtil = nil
	end

	if slot0.metaSkillPage then
		slot0.metaSkillPage:Destroy()

		slot0.metaSkillPage = nil
	end
end

return slot0_0
