slot0 = class("IslandSeasonTaskPanel", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "IslandSeasonTaskPanel"
end

slot0.OnLoaded = function(slot0)
	slot1 = slot0._tf:Find("content")
	slot0.getAllBtn = slot1:Find("get_all")

	setText(slot0.getAllBtn:Find("Text"), i18n("island_season_task_collectall"))
	setActive(slot1:Find("tpl"), false)

	slot0.scrollCom = slot1:Find("view"):GetComponent("LScrollRect")
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.getAllBtn, function ()
		slot0_1:emit(IslandMediator.ON_SUBMIT_TASK_ONE_STEP, slot0_1.canSubmitIds)
	end, SFX_PANEL)

	slot0_1.scrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateTask(slot0, tf(slot1))
	end
end

slot0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot7, slot11, slot4_1, slot6_1
	slot3 = slot0_1.taskIds[slot1 + 1]
	slot2.name = slot3

	setText(slot2:Find("get/Text"), i18n("island_season_task_collect"))
	setText(slot2:Find("got/Text"), i18n("island_season_task_collected"))

	slot4_1 = slot0_1.taskVODic[slot3]
	slot5 = pg.island_task[slot3]

	setText(slot2:Find("desc"), slot5.task_desc)
	setText(slot2:Find("name"), slot5.name)

	slot6_1 = IslandTask.GetAwardsStatic(slot3)

	UIItemList.StaticAlign(slot2:Find("awards"), slot2:Find("awards/tpl"), #slot6_1, function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, slot6_1[slot1_2 + 1], {
				style = "island"
			})
			onButton(slot0_1, slot2, function ()
				slot0_1.contextData:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot6_1[slot1_2 + 1]
				})
			end)
		end
	end)

	slot7 = pg.island_task_target[slot5.target_id[1]].target_num

	setText(slot2:Find("progress"), (slot4_1 and slot4_1:GetTargetList()[1]:GetProgress() or slot7) .. "/" .. slot7)

	slot11 = slot2

	setActive(slot2.Find(slot11, "get_bg"), slot4_1 and slot4_1:IsFinish())

	slot11 = slot2

	setActive(slot2.Find(slot11, "get"), slot4_1 and slot4_1:IsSubmitOnUI() and slot4_1:IsFinish())
	setActive(slot2:Find("got"), not slot4_1)
	setText(slot2:Find("get/Text"), i18n("island_season_task_collect"))
	setText(slot2:Find("got/Text"), i18n("island_season_task_collected"))
	onButton(slot0_1, slot2:Find("get"), function ()
		slot0_1:emit(IslandMediator.ON_SUBMIT_TASK, slot4_1.id)
	end, SFX_PANEL)
end

slot0.Show = function(slot0)
	slot0.super.Show(slot0)
	slot0:Flush()
	IslandGuideChecker.CheckGuide("ISLAND_GUIDE_16")
end

slot0.Flush = function(slot0_1)
	local slot1, slot7
	slot0_1.taskIds = slot0_1.contextData.season:GetTaskIds()
	slot0_1.taskVODic = {}
	slot1 = getProxy(IslandProxy):GetIsland():GetTaskAgency()

	for slot5, slot6 in ipairs(slot0_1.contextData.season:GetTaskIds()) do
		slot7 = slot1:GetTask(slot6)

		if slot7 then
			slot0_1.taskVODic[slot6] = slot7
		end
	end

	table.sort(slot0_1.taskIds, CompareFuncs({
		function (slot0)
			return slot0_1.taskVODic[slot0] and slot0_1.taskVODic[slot0]:IsFinish() and 0 or 1
		end,
		function (slot0)
			return slot0_1.taskVODic[slot0] and 0 or 1
		end,
		function (slot0)
			return slot0
		end
	}))
	slot0_1.scrollCom:SetTotalCount(#slot0_1.taskIds, -1)

	slot0_1.canSubmitIds = underscore.select(slot0_1.taskIds, function (slot0)
		return slot0_1.taskVODic[slot0] and slot0_1.taskVODic[slot0]:IsSubmitOnUI() and slot0_1.taskVODic[slot0]:IsFinish()
	end)

	setActive(slot0_1.getAllBtn, #slot0_1.canSubmitIds > 0)
end

slot0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollCom)
end

return slot0
