local slot0_0
slot0_0 = class("NewEducateSelectScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewEducateSelectUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot4, slot8, slot9, slot10, slot11, slot1_1
	slot1_1 = {
		"ui/PerformUI",
		"cue/qe-ova-10.b",
		"painting/linghangyuan1_1",
		"storyicon/zhihuiguan",
		"ui/neweducatecommonui_atlas",
		"ui/neweducatescheduleui_atlas",
		"cue/story-richang-quiet.b"
	}

	slot2 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	for slot6, slot7 in ipairs(pg.secretary_special_ship.all) do
		slot8 = pg.secretary_special_ship[slot7].prefab

		if noEmptyStr(slot8) and not table.contains(slot1_1, "painting/" .. slot8) then
			slot2("painting/" .. slot8)
			slot2("paintingface/" .. slot8)
			slot2("squareicon/" .. slot8)
			slot2("qicon/" .. slot8)
		end
	end

	for slot6, slot7 in ipairs(pg.child2_benefit_list.all) do
		slot8 = pg.child2_benefit_list[slot7].item_icon
		slot9 = pg.child2_benefit_list[slot7].item_icon_little

		if noEmptyStr(slot8) and not table.contains(slot1_1, "neweducateicon/" .. slot8) then
			slot2("neweducateicon/" .. slot8)
		end

		if noEmptyStr(slot9) and not table.contains(slot1_1, "neweducateicon/" .. slot9) then
			slot2("neweducateicon/" .. slot9)
		end
	end

	for slot6, slot7 in ipairs(pg.child2_resource.all) do
		slot8 = pg.child2_resource[slot7].icon
		slot9 = pg.child2_resource[slot7].item_icon

		if noEmptyStr(slot8) and not table.contains(slot1_1, "neweducateicon/" .. slot8) then
			slot2("neweducateicon/" .. slot8)
		end

		if noEmptyStr(slot9) and not table.contains(slot1_1, "neweducateicon/" .. slot9) then
			slot2("neweducateicon/" .. slot9)
		end
	end

	for slot6, slot7 in ipairs(pg.child2_attr.all) do
		slot8 = pg.child2_attr[slot7].icon
		slot9 = pg.child2_attr[slot7].item_icon

		if noEmptyStr(slot8) and not table.contains(slot1_1, "neweducateicon/" .. slot8) then
			slot2("neweducateicon/" .. slot8)
		end

		if noEmptyStr(slot9) and not table.contains(slot1_1, "neweducateicon/" .. slot9) then
			slot2("neweducateicon/" .. slot9)
		end
	end

	for slot6, slot7 in ipairs(pg.child2_memory.all) do
		slot8 = pg.child2_memory[slot7].pic

		if noEmptyStr(slot8) and not table.contains(slot1_1, "neweducateicon/" .. slot8) then
			slot2("neweducateicon/" .. slot8)
		end
	end

	for slot6, slot7 in ipairs(pg.child2_plan.all) do
		slot8 = pg.child2_plan[slot7].icon_square
		slot9 = pg.child2_plan[slot7].plan_rectangle_2

		if noEmptyStr(slot8) and not table.contains(slot1_1, "neweducateicon/" .. slot8) then
			slot2("neweducateicon/" .. slot8)
		end

		if noEmptyStr(slot9) and not table.contains(slot1_1, "neweducateicon/" .. slot9) then
			slot2("neweducateicon/" .. slot9)
		end
	end

	for slot6, slot7 in ipairs(pg.child2_site_display.all) do
		slot8 = pg.child2_site_display[slot7].event_icon
		slot9 = pg.child2_site_display[slot7].event_title

		if noEmptyStr(slot8) and not table.contains(slot1_1, "neweducateicon/" .. slot8) then
			slot2("neweducateicon/" .. slot8)
		end

		if noEmptyStr(slot9) and not table.contains(slot1_1, "neweducateicon/" .. slot9) then
			slot2("neweducateicon/" .. slot9)
		end
	end

	slot3 = getProxy(EducateProxy):GetSelectInfo()

	if slot3 and slot3.bg then
		slot2("bg/" .. slot3.bg)
	end

	slot4 = getProxy(NewEducateProxy)

	for slot8, slot9 in ipairs(pg.child2_data.all) do
		slot10 = slot4:GetChar(slot9)

		if slot10 then
			slot11 = slot10:GetSelectInfo()

			if slot11 and slot11.bg then
				slot2("bg/" .. slot11.bg)
			end
		end

		slot11 = pg.child2_data[slot9]

		if slot11 then
			if slot11.child2_data_personality_icon and #slot11.child2_data_personality_icon > 0 then
				for slot15, slot16 in ipairs(slot11.child2_data_personality_icon) do
					slot2("neweducateicon/" .. slot16)
				end
			end

			if noEmptyStr(slot11.personality_bar_icon) then
				slot2("neweducateicon/" .. slot11.personality_bar_icon)
			end

			if slot11.personality_tag_icon and #slot11.personality_tag_icon > 0 then
				for slot15, slot16 in ipairs(slot11.personality_tag_icon) do
					for slot20, slot21 in ipairs(slot16) do
						slot2("neweducateicon/" .. slot21)
					end
				end
			end

			if slot11.spine_char then
				for slot15, slot16 in pairs(slot11.spine_char) do
					slot2("char/" .. slot16)
				end
			end
		end
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0, slot1_1)
	local slot2
	slot2 = pg.PerformMgr.GetInstance()

	slot2:CheckLoad(function ()
		slot1_1()
	end)
end

slot0_0.init = function(slot0)
	slot0.rootTF = slot0._tf:Find("root")
	slot0.bgTF = slot0.rootTF:Find("bg")
	slot0.sureBtn = slot0.rootTF:Find("window/sure_btn")

	setText(slot0.sureBtn:Find("Text"), i18n("child2_enter"))

	slot0.hardSureBtn = slot0.rootTF:Find("window/hard_sure_btn")

	setText(slot0.hardSureBtn:Find("Text"), i18n("child2_hard_enter"))

	slot1 = slot0.rootTF:Find("window/info")
	slot0.hardTF = slot1:Find("hard")

	setText(slot0.hardTF:Find("Text"), i18n("child2_hard"))

	slot0.hardToggle = slot1:Find("hard/toggle")
	slot0.nameTF = slot1:Find("name")
	slot0.progressTF = slot1:Find("progress")
	slot0.gameTF = slot1:Find("game")
	slot0.topTF = slot0.rootTF:Find("adapt/top")
	slot0.contentTF = slot0.rootTF:Find("window/view/content")
end

slot0_0.InitData = function(slot0)
	slot0.infos = {
		[0] = getProxy(EducateProxy):GetSelectInfo()
	}
	slot1 = getProxy(NewEducateProxy)

	for slot5, slot6 in ipairs(pg.child2_data.all) do
		slot0.infos[slot6] = slot1:GetChar(slot6):GetSelectInfo()
	end

	slot0.playerID = getProxy(PlayerProxy):getRawData().id

	if NewEducateHelper.IsShowNewChildTip() then
		slot0.newId = pg.child2_data.all[#pg.child2_data.all]

		NewEducateHelper.ClearShowNewChildTip()
	end
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.topTF:Find("return_btn"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topTF:Find("btns/collect"), function ()
		slot0_1:emit(NewEducateSelectMediator.GO_SUBLAYER, Context.New({
			mediator = NewEducateCollectEntranceMediator,
			viewComponent = NewEducateCollectEntranceLayer,
			data = {
				isSelect = true,
				id = slot0_1.selectedId
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		slot0_1:EnterEasyMode()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.hardSureBtn, function ()
		slot0_1:EnterHardMode()
	end, SFX_PANEL)
	eachChild(slot0_1.contentTF, function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			local slot1
			slot1 = tonumber(slot0_2.name)

			if slot0 then
				PlayerPrefs.SetInt(slot0_1:GetSelectedLocalKey(), slot1)

				slot0_1.selectedId = slot1

				slot0_1:UpdataInfo()
				slot0_2:SetAsLastSibling()
			end
		end, SFX_PANEL)
	end)
	onToggle(slot0_1, slot0_1.hardToggle, function (slot0)
		quickPlayAnimation(slot0_1._tf:Find("root/window"), slot0 and "anim_educate_select_chage" or "anim_educate_select_chage2")
		setActive(slot0_1.hardSureBtn, slot0)
		setActive(slot0_1.sureBtn, not slot0)
		setText(slot0_1.gameTF, (slot0 and i18n("child2_hard") or "") .. i18n("child2_game_cnt", slot0_1.infos[slot0_1.selectedId].gameCnt))
	end, SFX_PANEL)
	slot0_1:InitData()
	triggerToggle(slot0_1.contentTF:Find(tostring(slot0_1.newId or PlayerPrefs.GetInt(slot0_1:GetSelectedLocalKey()) or 0)), true)
end

slot0_0.GetSelectedLocalKey = function(slot0)
	return NewEducateConst.NEW_EDUCATE_SELECT_ID .. "_" .. slot0.playerID
end

slot0_0.UpdataInfo = function(slot0)
	local slot1, slot2, slot5
	slot1 = slot0.infos[slot0.selectedId]

	setText(slot0.nameTF, slot1.name)
	setText(slot0.progressTF, slot1.progressStr)
	setImageSprite(slot0.bgTF, LoadSprite("bg/" .. slot1.bg), false)

	slot2 = slot0.selectedId > 1 and slot1.gameCnt > 1
	slot5 = slot2

	setActive(slot0.hardTF, slot5)
	triggerToggle(slot0.hardToggle, slot2 and slot1.isHard)
	slot0:CheckGuide(slot2)
end

slot0_0.EnterEasyMode = function(slot0_1)
	local slot1
	if slot0_1.selectedId == 0 then
		slot0_1:EnterScene()

		return
	end

	slot1 = {}

	if slot0_1.infos[slot0_1.selectedId].isHard then
		table.insert(slot1, function (slot0)
			local slot1
			slot1 = pg.NewStyleMsgboxMgr.GetInstance()

			slot1:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
				contentText = i18n("child2_switch_sure"),
				onConfirm = slot0
			})
		end)
		table.insert(slot1, function (slot0)
			slot0_1:emit(NewEducateSelectMediator.SWITCH_DIFFICULTY, {
				id = slot0_1.selectedId,
				difficulty = NewEducateChar.DIFFICULTY.EASY,
				callback = slot0
			})
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1:EnterScene()
	end)
end

slot0_0.EnterHardMode = function(slot0_1)
	local slot1
	if slot0_1.selectedId == 0 then
		return
	end

	slot1 = {}

	if not slot0_1.infos[slot0_1.selectedId].isHard then
		table.insert(slot1, function (slot0)
			local slot1
			slot1 = pg.NewStyleMsgboxMgr.GetInstance()

			slot1:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
				contentText = i18n("child2_switch_sure"),
				onConfirm = slot0
			})
		end)
		table.insert(slot1, function (slot0)
			slot0_1:emit(NewEducateSelectMediator.SWITCH_DIFFICULTY, {
				id = slot0_1.selectedId,
				difficulty = NewEducateChar.DIFFICULTY.HARD,
				callback = slot0
			})
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1:EnterScene()
	end)
end

slot0_0.EnterScene = function(slot0)
	if slot0.selectedId == 0 then
		slot0:emit(NewEducateSelectMediator.GO_SCENE, SCENE.EDUCATE, {
			isMainEnter = true
		})
	else
		slot0:emit(NewEducateSelectMediator.GO_SCENE, SCENE.NEW_EDUCATE, {
			isMainEnter = true,
			id = slot0.selectedId
		})
	end
end

slot0_0.CheckGuide = function(slot0, slot1)
	local slot2
	if slot1 and not pg.NewStoryMgr.GetInstance():IsPlayed("tb2_19") then
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = "tb2_19"
		})

		slot2 = pg.NewGuideMgr.GetInstance()

		slot2:Play("tb2_19", {
			slot0.selectedId
		})
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.contextData.isTb1 then
		slot0:emit(NewEducateBaseUI.ON_HOME)
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

return slot0_0
