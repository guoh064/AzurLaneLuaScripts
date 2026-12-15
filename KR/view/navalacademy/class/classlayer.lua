local slot0_0
slot0_0 = class("ClassLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ClassUI"
end

slot0_0.getResource = function(slot0)
	return {
		"ui/classui"
	}
end

slot0_0.SetStudents = function(slot0, slot1)
	slot0.shipGroups = slot1
end

slot0_0.SetCourse = function(slot0, slot1)
	slot0.course = slot1
end

slot0_0.SetClass = function(slot0, slot1)
	slot0.resClass = slot1
end

slot0_0.OnUpdateResField = function(slot0, slot1)
	if not isa(slot1, ClassResourceField) then
		return
	end

	slot0:SetClass(slot1)
	slot0:InitClassInfo()

	if slot0.resFieldPage:GetLoaded() and slot0.resFieldPage:isShowing() then
		slot0.resFieldPage:Update(slot1)
	end
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back")
	slot0.lessonTxt = slot0._tf:Find("blur_panel/adapt/bottom/lesson/mask/Text"):GetComponent("ScrollText")
	slot0.tranSpeedTxt = slot0._tf:Find("blur_panel/adapt/bottom/progress/proficiency/value"):GetComponent(typeof(Text))
	slot0.proficiencyProgressTxt = slot0._tf:Find("blur_panel/adapt/bottom/progress/proficiency/Text"):GetComponent(typeof(Text))
	slot0.proficiencyProgress = slot0._tf:Find("blur_panel/adapt/bottom/progress/proficiency/slider/Image")
	slot0.tranProgressTxt = slot0._tf:Find("blur_panel/adapt/bottom/progress/book/Text/value"):GetComponent(typeof(Text))
	slot0.tranProgress = slot0._tf:Find("blur_panel/adapt/bottom/progress/book/slider/Image")
	slot0.exp2ProficiencyRatioTxt = slot0._tf:Find("blur_panel/adapt/top/proficiency/Text"):GetComponent(typeof(Text))
	slot0.exp2ProficiencyRatio = slot0._tf:Find("blur_panel/adapt/top/proficiency")
	slot0.chatProficiency = slot0._tf:Find("blur_panel/adapt/top/proficiency/chat")
	slot0.chatProficiencyTxt = slot0.chatProficiency:Find("Text"):GetComponent(typeof(Text))
	slot0.helpBtn = slot0._tf:Find("blur_panel/adapt/top/btn_help")
	slot0.upgradeBtn = slot0._tf:Find("blur_panel/adapt/bottom/upgarde")
	slot1 = slot0._tf
	slot0.teacherSeat = slot1:Find("scene/desk0")
	slot0.studentSeats = {
		slot0._tf:Find("scene/desk1"),
		slot0._tf:Find("scene/desk2"),
		slot0._tf:Find("scene/desk3"),
		slot0._tf:Find("scene/desk4"),
		slot0._tf:Find("scene/desk5")
	}

	setText(slot0._tf:Find("blur_panel/adapt/bottom/progress/book/Text/label"), i18n("class_label_gen"))
	setText(slot0._tf:Find("blur_panel/adapt/bottom/progress/proficiency/label"), i18n("class_label_tran"))
	setText(slot0._tf:Find("blur_panel/adapt/bottom/upgarde/Text"), i18n("word_levelup"))

	slot0.chars = {}
	slot0.resFieldPage = ClassResourcePage.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(BaseUI.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("course_class_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		slot0_1.resFieldPage:ExecuteAction("Flush", slot0_1.resClass)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.exp2ProficiencyRatio, function ()
		slot0_1.chatProficiencyTxt.text = i18n("course_proficiency_tip", pg.gameset.level_get_proficency.key_value, slot0_1.resClass:GetExp2ProficiencyRatio() * slot0_1.course:getExtraRate())

		slot0_1:DisplayChatContent()
	end, SFX_PANEL)

	slot0_1.students = slot0_1:FilterStudents()

	slot0_1:InitClassInfo()
	slot0_1:DownloadClassRoomResList(function ()
		slot0_1:LoadClassRoom()
	end)
end

slot0_0.DisplayChatContent = function(slot0_1)
	local slot1
	setActive(slot0_1.chatProficiency, true)
	setButtonEnabled(slot0_1.exp2ProficiencyRatio, false)

	slot1 = LeanTween.scale(rtf(slot0_1.chatProficiency), Vector3(1.5, 1.5, 1), 0.3)
	slot1 = slot1:setFrom(Vector3.zero)

	slot1:setOnComplete(System.Action(function ()
		local slot0
		slot0 = LeanTween.scale(rtf(slot0_1.chatProficiency), Vector3(0, 0, 0), 0.2)
		slot0 = slot0:setDelay(2)

		slot0:setOnComplete(System.Action(function ()
			if not IsNil(slot0_1.exp2ProficiencyRatio) then
				setButtonEnabled(slot0_1.exp2ProficiencyRatio, true)
				setActive(slot0_1.chatProficiency, false)
			end
		end))
	end))
end

slot0_0.FilterStudents = function(slot0)
	local slot1
	slot1 = {}
	slot2 = slot0.course:getConfig("type")

	for slot6, slot7 in pairs(slot0.shipGroups) do
		if table.contains(slot2, slot7.shipConfig.type) then
			table.insert(slot1, slot7)
		end
	end

	if #slot1 > #slot0.studentSeats then
		shuffle(slot1)
	end

	return slot1
end

slot0_0.GetClassRoomResList = function(slot0)
	local slot1, slot2, slot7
	slot1 = {}
	slot2 = slot0.students
	slot2 = slot2 or {}
	slot6 = #slot0.studentSeats

	for slot6 = 1, math.min(#slot2, slot6) do
		slot7 = slot2[slot6]:GetSkin()

		if slot7 then
			slot0:InsertClassRoomCharRes(slot1, slot7.prefab)
		end
	end

	if slot0.course then
		slot0:InsertClassRoomCharRes(slot1, Ship.New({
			configId = slot0.course:getConfig("id")
		}):getPrefab())
	end

	return slot1
end

slot0_0.InsertClassRoomCharRes = function(slot0, slot1, slot2)
	local slot8
	if not slot2 or slot2 == "" then
		return
	end

	for slot7, slot8 in ipairs({
		"char/" .. slot2,
		"char/" .. slot2 .. "_hx"
	}) do
		slot8 = string.lower(slot8)

		if not table.contains(slot1, slot8) then
			table.insert(slot1, slot8)
		end
	end
end

slot0_0.DownloadClassRoomResList = function(slot0_1, slot1_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:GetClassRoomResList(), function ()
		if slot0_1.exited then
			return
		end

		slot1_1()
	end)
end

slot0_0.InitClassInfo = function(slot0)
	slot1 = slot0.resClass
	slot2 = slot0.course

	slot0.lessonTxt:SetText(i18n("course_class_name", slot2:getConfig("name_show")))

	slot0.tranSpeedTxt.text = "-" .. slot1:GetTranValuePreHour() .. "/h"
	slot3 = slot2:GetProficiency()
	slot4 = slot1:GetMaxProficiency()
	slot0.proficiencyProgressTxt.text = slot3 .. "/" .. slot4

	setFillAmount(slot0.proficiencyProgress, slot3 / slot4)

	slot6 = slot1:GetTarget()
	slot5 = slot1:GetPlayerRes() % slot6
	slot0.tranProgressTxt.text = " <color=#92FC63FF>" .. slot5 .. "</color>/" .. slot6

	setFillAmount(slot0.tranProgress, slot5 / slot6)

	slot0.exp2ProficiencyRatioTxt.text = slot1:GetExp2ProficiencyRatio() * slot2:getExtraRate() .. "%"
end

slot0_0.LoadClassRoom = function(slot0_1)
	local slot1, slot2, slot5_1
	slot1 = {}
	slot5_1 = #slot0_1.studentSeats

	for slot5_1 = 1, math.min(#slot0_1.students, slot5_1) do
		table.insert(slot1, function (slot0_2)
			local slot1, slot2
			slot1 = slot0_1.students[slot5_1]
			slot2 = slot0_1

			slot2:LoadChar(slot1:GetSkin().prefab, function (slot0)
				slot0_1:AddStudent(slot0, slot0_1.studentSeats[slot5_1])
				slot0_2()
			end)
		end)
	end

	table.insert(slot1, function (slot0_2)
		local slot1, slot2, slot3
		slot3 = slot0_1.course
		slot1 = Ship.New({
			configId = slot3:getConfig("id")
		})
		slot2 = slot0_1

		slot2:LoadChar(slot1:getPrefab(), function (slot0)
			slot0_1:AddTeacher(slot0, slot0_1.teacherSeat)
			slot0_2()
		end)
	end)

	slot2 = pg.UIMgr.GetInstance()

	slot2:LoadingOn()
	seriesAsync(slot1, function ()
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.AddStudent = function(slot0, slot1, slot2)
	slot1:SetLocalScale(Vector3(-0.9, 0.9, 1))
	slot1:SetLocalPosition(Vector3(37, 62, 0))
	slot1:SetParent(slot2)
	setActive(slot2:Find("icon"), true)
	slot1:SetAction("sit", 0)
	slot1:SetSiblingIndex(0)
end

slot0_0.AddTeacher = function(slot0, slot1, slot2)
	slot1:SetLocalScale(Vector3(0.9, 0.9, 1))
	slot1:SetLocalPosition(Vector3(0, 0, 0))
	slot1:SetParent(slot2)
	slot1:SetAction("stand2", 0)
end

slot0_0.willExit = function(slot0)
	slot0:ClearChars()
	slot0.resFieldPage:Destroy()

	slot0.resFieldPage = nil
end

slot0_0.LoadChar = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = SpineAnimChar.New()

	slot3:SetPaint(slot1_1)
	slot3:Load(true, function (slot0)
		if slot0_1.exited then
			slot0:Dispose()

			return
		end

		slot0:SetLayer(Layer.UI)

		slot0_1.chars[slot1_1] = slot0

		slot2_1(slot0)
	end)
end

slot0_0.ClearChars = function(slot0)
	for slot4, slot5 in pairs(slot0.chars) do
		slot5:Dispose()
	end

	slot0.chars = {}
end

slot0_0.onBackPressed = function(slot0)
	if slot0.resFieldPage and slot0.resFieldPage:GetLoaded() and slot0.resFieldPage:isShowing() then
		slot0.resFieldPage:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

return slot0_0
