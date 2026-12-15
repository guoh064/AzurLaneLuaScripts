slot0 = class("IslandActivityCheateTavernDailySignPage", import("Mod.Island.View.page.activity.IslandBaseActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1.uiView
	slot0_1.scrollCom = slot1:GetComponent("LScrollRect")

	slot0_1.scrollCom.onInitItem = function(slot0)
		slot0_1:InitAward(tf(slot0))
	end

	slot0_1.scrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateTask(slot0, tf(slot1))
	end

	onButton(slot0_1, slot0_1.uiGoBtn, function ()
		slot0_1:emit(IslandMediator.RECORD_PLAYER_POS)
		slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandCheaterTavernPrepareMainPage")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiRankBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = PlayRoomRankScene,
			mediator = PlayRoomRankMediator,
			data = {
				gameType = 101
			}
		}))
	end)
	setText(slot0_1.uiGoText, i18n("bar_ui_check1"))
	setText(slot0_1.uiGotText, i18n("bar_ui_check2"))
end

slot0.UpdateTaskData = function(slot0_1)
	local slot1
	slot1 = slot0_1.actTaskProxy
	slot0_1.taskVOs = slot1:getTaskById(slot0_1.activity.id)
	slot1 = slot0_1.actTaskProxy
	slot0_1.finishTaksVOs = slot1:getFinishTaskById(slot0_1.activity.id)
	slot0_1.taskDic = {}

	_.each(slot0_1.taskVOs, function (slot0)
		slot0_1.taskDic[slot0.id] = slot0
	end)
	_.each(slot0_1.finishTaksVOs, function (slot0)
		slot0_1.taskDic[slot0.id] = slot0
	end)
end

slot0.InitAward = function(slot0, slot1)
end

slot0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot11, slot8_1
	slot3 = tf(slot2)
	slot4 = slot1 + 1
	slot5 = slot0_1.taskGroup[slot4]
	slot6 = slot0_1.taskDic[slot5]
	slot7 = slot3:Find("IslandItemTpl")
	slot8_1 = Drop.Create(slot0_1.taskConfig[slot5].award_display[1])

	if slot4 >= 1 then
		updateCustomDrop(slot7, slot8_1, {
			style = "island"
		})
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(IslandMediator.SHOW_MSG_BOX, {
				title = i18n("island_word_desc"),
				type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
				dropData = slot8_1
			})
		end, SFX_PANEL)
		onButton(slot0_1, slot3:Find("canget"), function ()
			pg.m02:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
				inIsland = true,
				act_id = slot0_1.activity.id,
				task_ids = slot0_1:GetCanSubmitTaskIds()
			})
		end, SFX_PANEL)
	end

	setText(slot3:Find("target"), "Day" .. tostring(slot4))

	slot11 = slot3

	setActive(slot3.Find(slot11, "got"), slot6 and slot6:isOver())

	slot11 = slot3

	setActive(slot3.Find(slot11, "canget"), slot6 and slot6:getTaskStatus() == 1 and not slot6:isOver())

	slot11 = slot3

	setActive(slot3.Find(slot11, "lock"), slot6 and slot6:getTaskStatus() == -1 and not slot6:isOver())
end

slot0.OnDataSetting = function(slot0)
	slot0.actTaskProxy = getProxy(ActivityTaskProxy)
	slot0.taskGroup = underscore.flatten(slot0.activity:getConfig("config_data"))
	slot0.taskConfig = pg.task_data_template
end

slot0.OnFirstFlush = function(slot0)
	slot0.scrollCom:SetTotalCount(5)
end

slot0.OnUpdateFlush = function(slot0)
	slot0:UpdateTaskData()
	slot0.scrollCom:SetTotalCount(5)
	setText(slot0.uiPtNum, PlayRoomTools.GetPtScrore(slot0:GetGameType()))
	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. PlayRoomTools.GetPtScoreIcon(slot0:GetGameType()), "", slot0.uiPtIcon)
end

slot0.OnShowFlush = function(slot0)
end

slot0.GetGameType = function(slot0)
	return 101
end

slot0.GetCanSubmitTaskIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.taskVOs) do
		if slot6:getTaskStatus() == 1 and not slot6:isOver() then
			table.insert(slot1, slot6.id)
		end
	end

	return slot1
end

slot0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollCom)
end

return slot0
