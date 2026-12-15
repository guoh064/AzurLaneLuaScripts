local slot0_0, slot1_0
slot0_0 = class("IslandSeasonPage", import("...base.IslandBasePage"))
slot0_0.CLOSE = "IslandSeasonPage:CLOSE"
slot0_0.UPDATE_REDDOT = "IslandSeasonPage:UPDATE_REDDOT"
slot0_0.PAGE_ACTIVITY = "activity"
slot0_0.PAGE_PT = "pt"
slot0_0.PAGE_TASK = "task"
slot0_0.PAGE_SHOP = "shop"
slot0_0.PAGE_RANK = "rank"
slot0_0.PAGE_REVIEW = "review"

slot0_0.getUIName = function(slot0)
	return "IslandSeasonUI"
end

slot0_0.Preload = function(slot0, slot1)
	pg.PoolMgr.GetInstance():PreloadAsset("ui/IslandSeasonActivityPanel", "", nil, true, slot1)
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6
	slot1 = slot0_1._tf
	slot0_1.blurTF = slot1:Find("blur")
	slot2 = slot0_1.blurTF

	setText(slot2:Find("adapt/top/title/Text"), i18n("island_season_title"))

	slot1 = slot0_1.blurTF
	slot0_1.ptTitleTF = slot1:Find("pt_title")
	slot1 = slot0_1.blurTF
	slot0_1.otherTitleTF = slot1:Find("other_title")
	slot1 = slot0_1.blurTF
	slot1 = slot1:Find("pages")
	slot5 = slot1
	slot6 = slot0_1.event
	slot0_1.pages = {
		[slot0_0.PAGE_ACTIVITY] = IslandSeasonActivityPanel.New(slot1, slot0_1.event, slot0_1.contextData),
		[slot0_0.PAGE_PT] = IslandSeasonPtPanel.New(slot1, slot0_1.event, setmetatable({
			ShowMsgBox = function (slot0, slot1)
				slot0_1:ShowMsgBox(slot1)
			end
		}, {
			__index = slot0_1.contextData
		})),
		[slot0_0.PAGE_TASK] = IslandSeasonTaskPanel.New(slot1, slot0_1.event, setmetatable({
			ShowMsgBox = function (slot0, slot1)
				slot0_1:ShowMsgBox(slot1)
			end
		}, {
			__index = slot0_1.contextData
		})),
		[slot0_0.PAGE_SHOP] = IslandSeasonShopPanel.New(slot1, slot0_1.event, setmetatable({
			openBuyLayer = function (slot0, slot1)
				slot0_1:OpenPage(IslandShopItemLayer, slot0, slot1)
			end
		}, {
			__index = slot0_1.contextData
		})),
		[slot0_0.PAGE_RANK] = IslandSeasonRankPanel.New(slot5, slot6, setmetatable({
			ShowMsgBox = function (slot0, slot1)
				slot0_1:ShowMsgBox(slot1)
			end
		}, {
			__index = slot0_1.contextData
		}))
	}

	for slot5, slot6 in pairs(slot0_1.pages) do
		slot6:RegisterView(slot0_1.viewComponent)
	end

	slot2 = IslandSeasonAgency.GetCurrentSeason() == 1

	if not slot2 then
		slot0_1.pages[slot0_0.PAGE_REVIEW] = IslandSeasonReviewPanel.New(slot1, slot0_1.event, slot0_1.contextData)
	end

	slot0_1.togglesTF = slot0_1.blurTF:Find("toggles/content")

	setActive(slot0_1.togglesTF:Find(slot0_0.PAGE_REVIEW), not slot2)

	slot3 = function(slot0, slot1)
		setText(slot0:Find("sel/Text"), slot1)
		setText(slot0:Find("sel/Text/shandw"), slot1)
		setText(slot0:Find("unsel/Text"), slot1)
		setText(slot0:Find("unsel/Text/shandw"), slot1)
	end

	slot3(slot0_1.togglesTF:Find("activity"), i18n("island_season_activity"))
	slot3(slot0_1.togglesTF:Find("pt"), i18n("island_season_pt"))
	slot3(slot0_1.togglesTF:Find("task"), i18n("island_season_task"))
	slot3(slot0_1.togglesTF:Find("shop"), i18n("island_season_shop"))
	slot3(slot0_1.togglesTF:Find("rank"), i18n("island_season_charts"))
	slot3(slot0_1.togglesTF:Find("review"), i18n("island_season_review"))

	slot0_1.playRoomPop = PlayRoomPop.New(slot0_1.blurTF:Find("playRoomPop"), slot0_1)

	slot0_1.playRoomPop:didEnter()
end

slot0_0.Close = function(slot0, slot1)
	slot0:emit(IslandMediator.PLAY_ROOM_MATCH_STOP)
	slot0:Hide(slot1)
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.blurTF:Find("adapt/top/back"), function ()
		slot0_1:Close(true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.blurTF:Find("adapt/top/help"), function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_WHITOUT_BTN,
			content = i18n("island_season_help")
		})
	end, SFX_PANEL)
	eachChild(slot0_1.togglesTF, function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1.curPage = slot0_2.name

				slot0_1:SwitchPage()
			end
		end, SFX_PANEL)
	end)
	slot0_1:bind(slot0_0.CLOSE, function ()
		slot0_1:Close(false)
	end)
	slot0_1:bind(slot0_0.UPDATE_REDDOT, function (slot0, slot1)
		slot0_1:UpdateRedDot(slot1)
	end)
	slot0_1:UpdateRedDot()
end

slot0_0.UpdateRedDot = function(slot0, slot1_1)
	eachChild(slot0.togglesTF, function (slot0)
		if not slot1_1 or slot0.name == slot1_1 then
			setActive(slot0:Find("red"), IslandSeasonRedDotHelper.TipTag(slot0.name))
		end
	end)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(ActivityProxy.ACTIVITY_UPDATED, slot0.FlushActivityPage)
	slot0:AddListener(IslandSeasonAgency.ADD_PT, slot0.FlushPtPage)
	slot0:AddListener(GAME.ISLAND_GET_SEASON_PT_AWARD_DONE, slot0.FlushPtPage)
	slot0:AddListener(GAME.ISLAND_SUBMIT_TASK_DONE, slot0.OnSubmitTaskDone)
	slot0:AddListener(GAME.ISLAND_SUBMIT_TASK_ONE_STEP_DONE, slot0.OnSubmitTaskDone)
	slot0:AddListener(GAME.ISLAND_SHOP_OP_DONE, slot0.FlushShopPage)
	slot0:AddListener(GAME.ISLAND_GET_SEASON_RANK_DONE, slot0.OnGetRankData)
	slot0:AddListener(IslandTaskAgency.TASK_ADDED, slot0.OnTaskAdded)
	slot0:AddListener(IslandTaskAgency.TASK_UPDATED, slot0.OnTaskUpdate)
	slot0:AddListener(IslandTaskAgency.TASK_REMOVED, slot0.OnTaskRemove)
	slot0:AddListener(IslandTaskAgency.TASK_FINISH, slot0.OnTaskFinish)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(ActivityProxy.ACTIVITY_UPDATED, slot0.FlushActivityPage)
	slot0:RemoveListener(IslandSeasonAgency.ADD_PT, slot0.FlushPtPage)
	slot0:RemoveListener(GAME.ISLAND_GET_SEASON_PT_AWARD_DONE, slot0.FlushPtPage)
	slot0:RemoveListener(GAME.ISLAND_SUBMIT_TASK_DONE, slot0.OnSubmitTaskDone)
	slot0:RemoveListener(GAME.ISLAND_SUBMIT_TASK_ONE_STEP_DONE, slot0.OnSubmitTaskDone)
	slot0:RemoveListener(GAME.ISLAND_SHOP_OP_DONE, slot0.FlushShopPage)
	slot0:RemoveListener(GAME.ISLAND_GET_SEASON_RANK_DONE, slot0.OnGetRankData)
	slot0:RemoveListener(IslandTaskAgency.TASK_ADDED, slot0.OnTaskAdded)
	slot0:RemoveListener(IslandTaskAgency.TASK_UPDATED, slot0.OnTaskUpdate)
	slot0:RemoveListener(IslandTaskAgency.TASK_REMOVED, slot0.OnTaskRemove)
	slot0:RemoveListener(IslandTaskAgency.TASK_FINISH, slot0.OnTaskFinish)
end

slot0_0.OnShow = function(slot0, slot1)
	local slot2
	slot0.contextData.season = getProxy(IslandProxy):GetIsland():GetSeasonAgency():GetSeason()
	slot2 = slot0.contextData

	if slot1 and slot1.target_act_id then
		triggerToggle(slot0.togglesTF:Find(slot0_0.PAGE_ACTIVITY), true)
		slot0.pages[slot0_0.PAGE_ACTIVITY]:ExecuteAction("verifyTabs", slot1.target_act_id)
	else
		triggerToggle(slot0.togglesTF:Find(slot0_0.PAGE_ACTIVITY), true)
	end

	slot0.playRoomPop:Show(true)
end

slot1_0 = {
	[slot0_0.PAGE_ACTIVITY] = 1,
	[slot0_0.PAGE_PT] = 2,
	[slot0_0.PAGE_TASK] = 3,
	[slot0_0.PAGE_SHOP] = 3,
	[slot0_0.PAGE_RANK] = 3,
	[slot0_0.PAGE_REVIEW] = 4
}

slot0_0.SwitchPage = function(slot0)
	local slot6
	for slot4, slot5 in pairs(slot0.pages) do
		if slot4 == slot0.curPage then
			slot5:ExecuteAction("Show")
		else
			slot5:ExecuteAction("Hide")
		end

		slot6 = slot1_0[slot0.curPage]

		SetCompomentEnabled(slot0.blurTF, "Image", slot6 == 1 or slot6 == 3 or slot6 == 4)
		setActive(slot0.ptTitleTF, slot6 == 2)
		setActive(slot0.otherTitleTF, slot6 == 3)

		if slot6 == 1 or slot6 == 3 or slot6 == 4 then
			slot0:OverlayPanel(slot0.blurTF, {
				pbList = {
					slot0.blurTF
				}
			})
		else
			slot0:UnOverlayPanel(slot0.blurTF, slot0._tf)
		end
	end
end

slot0_0.UpdateTaskAct = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_ACTIVITY]:ExecuteAction("OnTaskUpdate", slot1)
end

slot0_0.OnTaskAdded = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0:UpdateTaskAct(slot1.id)
end

slot0_0.OnTaskUpdate = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0:UpdateTaskAct(slot1.id)
end

slot0_0.OnTaskRemove = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0:UpdateTaskAct(slot1.id)
end

slot0_0.OnTaskFinish = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0:UpdateTaskAct(slot1)
end

slot0_0.FlushActivityPage = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_ACTIVITY]:ExecuteAction("updateActivity", slot1)
end

slot0_0.FlushPtPage = function(slot0)
	slot0.contextData.season = getProxy(IslandProxy):GetIsland():GetSeasonAgency():GetSeason()

	slot0.pages[slot0_0.PAGE_PT]:ExecuteAction("Flush")
	slot0:UpdateRedDot(slot0_0.PAGE_PT)
end

slot0_0.OnSubmitTaskDone = function(slot0)
	slot0:FlushTaskPage()
	slot0.pages[slot0_0.PAGE_ACTIVITY]:ExecuteAction("flushTabs")
	slot0:UpdateRedDot(slot0_0.PAGE_TASK)
end

slot0_0.FlushTaskPage = function(slot0)
	slot0.pages[slot0_0.PAGE_TASK]:ExecuteAction("Flush")
end

slot0_0.FlushShopPage = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_SHOP]:ExecuteAction("Flush")

	if slot1.operation == IslandConst.SHOP_BUY_COMMODITY then
		slot0:OpenPage(IslandShopBuySuccessLayer, slot1.awards)
	end
end

slot0_0.OnGetRankData = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_RANK]:ExecuteAction("UpdateRankVOs", slot1.seasonId, slot1.list, slot1.playerInfo)
	slot0.pages[slot0_0.PAGE_RANK]:ExecuteAction("UpdataRankView")

	if slot0.pages[slot0_0.PAGE_REVIEW] then
		slot0.pages[slot0_0.PAGE_REVIEW]:ExecuteAction("UpdateRankVOs", slot1.seasonId, slot1.list, slot1.playerInfo)
		slot0.pages[slot0_0.PAGE_REVIEW]:ExecuteAction("UpdataIcon")
	end
end

slot0_0.OnHide = function(slot0)
	slot0.playRoomPop:Show(false)
	slot0:UnOverlayPanel(slot0.blurTF, slot0._tf)
	slot0.pages[slot0_0.PAGE_PT]:OnHide()
	slot0.pages[slot0_0.PAGE_ACTIVITY]:OnHide()

	if slot0.pages[slot0_0.PAGE_REVIEW] then
		slot0.pages[slot0_0.PAGE_REVIEW]:Hide()
	end
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0_0.OnDestroy = function(slot0)
	slot0:OnHide()
	slot0.playRoomPop:willExit()

	slot0.playRoomPop = nil

	for slot4, slot5 in pairs(slot0.pages) do
		if slot5 then
			slot5:Destroy()

			slot5 = nil
		end
	end
end

slot0_0.OnEnable = function(slot0)
	slot0:OnShow()
end

return slot0_0
