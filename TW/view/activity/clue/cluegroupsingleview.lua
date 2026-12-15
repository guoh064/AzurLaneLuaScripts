local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("ClueGroupSingleView", import("view.base.BaseUI"))
slot1_0 = pg.activity_clue
slot2_0 = pg.activity_clue_group
slot3_0 = 0.6
slot4_0 = 1

slot0.getUIName = function(slot0)
	return "ClueGroupSingleUI"
end

slot0.init = function(slot0)
	slot0.clueGroupTf = slot0._tf:Find("clueGroup")

	setText(slot0.clueGroupTf:Find("goBtn/Text"), i18n("clue_task_goto"))
	setText(slot0._tf:Find("closeTip"), i18n("clue_close_tip"))

	slot0.timerList = {}
end

slot0.didEnter = function(slot0_1)
	slot0_1.activityId = ActivityConst.Valleyhospital_ACT_ID
	slot0_1.playerId = getProxy(PlayerProxy):getRawData().id
	slot0_1.investigatingGroupId = PlayerPrefs.GetInt("investigatingGroupId_" .. slot0_1.activityId .. "_" .. slot0_1.playerId)
	slot0_1.taskProxy = getProxy(TaskProxy)

	onButton(slot0_1, slot0_1._tf:Find("mask"), function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	slot0_1:SetClueGroup()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.SetClueGroup = function(slot0_1)
	local slot2, slot4, slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot1_1, slot3_1, slot6_1
	slot1_1 = slot0_1.contextData.clueGroupId
	slot2 = slot0_1.contextData.submitClueIds
	slot3_1 = slot0_1.clueGroupTf
	slot4 = slot2_0[slot1_1]
	slot5 = slot1_0.get_id_list_by_group[slot1_1]
	slot6_1 = {
		slot1_0[slot5[1]],
		slot1_0[slot5[2]],
		slot1_0[slot5[3]]
	}
	slot7 = slot0_1.taskProxy:getTaskVO(tonumber(slot6_1[3].task_id)):getProgress()
	slot8 = {}

	for slot12 = 1, 3 do
		slot8[slot12] = slot0_1.taskProxy:getFinishTaskById(tonumber(slot6_1[slot12].task_id))
	end

	setText(slot3_1:Find("title/Text"), slot4.title)
	setActive(slot3_1:Find("title/Text"), slot8[1] or slot8[2] or slot8[3])
	setActive(slot3_1:Find("title/lock"), not slot8[1] and not slot8[2] and not slot8[3])
	LoadImageSpriteAsync("cluepictures/" .. slot4.pic, "", slot3_1:Find("picture"), true)

	if slot4.type == 1 then
		slot3_1:Find("picture").localScale = Vector3(1, 1, 1)
	else
		slot3_1:Find("picture").localScale = Vector3(0.6, 0.6, 1)
	end

	setActive(slot3_1:Find("picture/lockSite"), slot4.type == 1 and not slot8[1] and not slot8[2] and not slot8[3])
	setActive(slot3_1:Find("picture/lockChara"), slot4.type == 2 and not slot8[1] and not slot8[2] and not slot8[3])

	slot9 = false

	for slot13_1 = 1, 3 do
		if slot8[slot13_1] then
			setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot13_1), slot6_1[slot13_1].desc)
		elseif slot0_1.investigatingGroupId == slot1_1 then
			setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot13_1), "<color=#858593>" .. slot6_1[slot13_1].unlock_desc .. slot6_1[slot13_1].unlock_num .. i18n("clue_task_tip", slot7) .. "</color>")
		elseif not slot9 then
			slot9 = true

			setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot13_1), "<color=#858593>" .. slot6_1[slot13_1].unlock_desc .. slot6_1[slot13_1].unlock_num .. i18n("clue_task_tip", slot7) .. "</color>")
		else
			setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot13_1), "<color=#858593>？？？</color>")
		end
	end

	setActive(slot3_1:Find("goBtn/selected"), slot0_1.investigatingGroupId == slot1_1)
	onButton(slot0_1, slot3_1:Find("goBtn"), function ()
		slot0_1.investigatingGroupId = slot1_1

		PlayerPrefs.SetInt("investigatingGroupId_" .. slot0_1.activityId .. "_" .. slot0_1.playerId, slot1_1)
		setActive(slot3_1:Find("goBtn/selected"), true)

		if slot0_1.pageIndex == 1 then
			slot0_1:ShowSitePage()
		elseif slot0_1.pageIndex == 2 then
			slot0_1:ShowCharaPage()
		end

		slot0_1:OpenChapter(slot1_1)
		slot0_1:closeView()
	end, SFX_PANEL)

	if not slot8[1] and not slot8[2] and not slot8[3] then
		setActive(slot0_1.clueGroupTf:Find("triangle"), false)
	else
		setActive(slot0_1.clueGroupTf:Find("triangle"), true)
		setActive(slot0_1.clueGroupTf:Find("triangle"), slot0_1.clueGroupTf:Find("clueScroll"):GetComponent(typeof(ScrollRect)).normalizedPosition.y > 0.01)
		onScroll(slot0_1, slot0_1.clueGroupTf:Find("clueScroll"), function (slot0)
			setActive(slot0_1.clueGroupTf:Find("triangle"), slot0.y > 0.01)
		end)
	end

	slot11 = slot0_1._tf
	slot12 = slot11

	setActive(slot11.Find(slot12, "top"), slot2 and #slot2 > 0)

	if slot2 and #slot2 > 0 then
		if table.contains(slot2, slot5[1]) then
			local slot13_1
			setActive(slot3_1:Find("title/Text"), false)
			setActive(slot3_1:Find("title/lock"), true)
			setActive(slot3_1:Find("picture/lockSite"), slot4.type == 1)
			setActive(slot3_1:Find("picture/lockChara"), slot4.type == 2)

			for slot13_1 = 1, #slot2 do
				if slot0_1.investigatingGroupId == slot1_1 then
					setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot13_1), "<color=#858593>" .. slot6_1[slot13_1].unlock_desc .. slot6_1[slot13_1].unlock_num .. "</color>")
				else
					setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot13_1), "<color=#858593>？？？</color>")
				end
			end

			slot0_1:StartTimer(function ()
				local slot0, slot1, slot3
				slot1 = slot3_1

				setActive(slot1:Find("title/Text"), true)

				slot0 = slot3_1
				slot0 = slot0:Find("title")
				slot0 = slot0:GetComponent(typeof(Animation))
				slot0 = slot0:Play("anim_clue_single_unlock1")
				slot1 = slot0_1
				slot3 = slot3_1

				slot1:SetEndAniEvent(slot3:Find("title"), function ()
					setActive(slot3_1:Find("title/lock"), false)
				end)
			end, slot3_0)

			slot13_1 = slot3_0

			slot0_1:StartTimer(function ()
				local slot0, slot1, slot3
				slot0 = slot3_1
				slot0 = slot0:Find("picture")
				slot0 = slot0:GetComponent(typeof(Animation))
				slot0 = slot0:Play("anim_clue_single_unlock")
				slot1 = slot0_1
				slot3 = slot3_1

				slot1:SetEndAniEvent(slot3:Find("picture"), function ()
					setActive(slot3_1:Find("picture/lockSite"), false)
					setActive(slot3_1:Find("picture/lockChara"), false)
				end)
			end, slot13_1)

			for slot13_1 = 1, #slot2 do
				slot0_1:StartTimer(function ()
					setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot13_1), slot6_1[slot13_1].desc)
				end, slot4_0 * slot13_1 + slot3_0)
			end
		else
			slot10 = table.indexof(slot5, slot2[1])

			for slot14 = slot10, 3 do
				if slot0_1.investigatingGroupId == slot1_1 then
					setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot14), "<color=#858593>" .. slot6_1[slot14].unlock_desc .. slot6_1[slot14].unlock_num .. "</color>")
				else
					local slot15_1
					slot15_1 = setText

					slot15_1(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot14), "<color=#858593>？？？</color>")
				end
			end

			slot11 = 1

			for slot15_1 = slot10, slot10 + #slot2 - 1 do
				slot0_1:StartTimer(function ()
					setText(slot3_1:Find("clueScroll/Viewport/Content/clue" .. slot15_1), slot6_1[slot15_1].desc)
				end, slot4_0 * slot11)

				slot11 = slot11 + 1
			end
		end

		setActive(slot3_1:Find("goBtn"), false)
	else
		slot10 = setActive
		slot11 = slot3_1:Find("goBtn")
		slot12 = not slot8[1] or not slot8[2] or not slot8[3]

		slot10(slot11, slot12)
	end
end

slot0.OpenChapter = function(slot0, slot1)
	slot0:emit(ClueGroupSingleMediator.OPEN_CLUE_JUMP, slot1)
end

slot0.StartTimer = function(slot0, slot1, slot2)
	slot3 = Timer.New(slot1, slot2, 1)

	slot3:Start()
	table.insert(slot0.timerList, slot3)
end

slot0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in ipairs(slot0.timerList) do
		slot5:Stop()
	end

	slot0.timerList = {}
end

slot0.SetEndAniEvent = function(slot0, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetComponent(typeof(DftAniEvent))

	if slot3_1 then
		slot3_1:SetEndEvent(function ()
			slot2_1()
			slot3_1:SetEndEvent(nil)
		end)
	end
end

slot0.willExit = function(slot0)
	slot0:RemoveAllTimer()
end

slot0.onBackPressed = function(slot0)
	slot0:closeView()
end

return slot0
