local slot0_0
slot0_0 = class("BlackSunSkinMagazinePage", import("view.activity.CorePage.CoreActivityPage"))
slot0_0.SHOW_AFTER_PAGE = 1
slot0_0.SHOW_BEFORE_PAGE = 2
slot0_0.DURATION_PARAMETER = 2000
slot0_0.gotLenAfter = {
	755,
	158
}
slot0_0.gotLenBefore = {
	535,
	120
}

slot0_0.OnInit = function(slot0)
	slot0.beforeItemList = slot0._tf:Find("AD/items_before")
	slot0.afterItemList = slot0._tf:Find("AD/items_after")
	slot0.countTf = slot0._tf:Find("AD/task/count")
	slot0.awardTf = slot0._tf:Find("AD/task/IconTpl")
	slot0.btnGroup = slot0._tf:Find("AD/btn_group")
	slot0.goAfter = slot0.btnGroup:Find("go_after")
	slot0.goBefore = slot0.btnGroup:Find("go_before")
	slot0.goBeforeMask = slot0.goBefore:Find("mask")
	slot0.notEnd = slot0.btnGroup:Find("not_end")
	slot0.notEndText = slot0.notEnd:Find("Text")
	slot0.ruleAfter = slot0._tf:Find("AD/task/rule1")
	slot0.ruleBefore = slot0._tf:Find("AD/task/rule2")
	slot0.pageIndexes = {}
	slot0.LTList = {}
end

slot0_0.OnDataSetting = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)

	slot0:RefreshData()
end

slot0_0.GetPageLink = function(slot0)
	return {
		slot0.activity:getConfig("config_client").sub_act_id
	}
end

slot0_0.GetTodayTimesByAct = function(slot0, slot1)
	local slot2, slot3
	if slot1 == nil or slot1:isEnd() then
		return 0
	end

	slot2 = pg.TimeMgr.GetInstance()
	slot3 = slot2:GetServerTime()

	if slot3 < slot1:getStartTime() then
		return 0
	end

	return math.min((slot2:DiffDay(slot1:getStartTime(), slot3) + 1) * slot1:getConfig("config_id"), #slot1:getConfig("config_data"))
end

slot0_0.GetUsedCount = function(slot0, slot1)
	local slot2
	if slot1 == nil then
		return 0
	end

	slot2 = 0
	slot6 = "config_data"

	for slot6, slot7 in ipairs(slot1:getConfig(slot6)) do
		if slot0.taskProxy:getFinishTaskById(slot7) then
			slot2 = slot2 + 1
		end
	end

	return math.max(slot1:getData1(), slot2)
end

slot0_0.GetAllUsed = function(slot0)
	return slot0:GetUsedCount(slot0.activity) + slot0:GetUsedCount(slot0.beforeActivity)
end

slot0_0.GetIndex = function(slot0, slot1)
	local slot2
	slot2 = slot1:getConfig("config_data")
	slot3 = #slot2

	for slot7 = 1, #slot2 do
		if not slot0.taskProxy:getFinishTaskById(slot2[slot7]) then
			slot3 = slot7

			break
		end
	end

	return slot3
end

slot0_0.GetShowPage = function(slot0)
	local slot1, slot3
	if slot0.beforeActivity ~= nil then
		slot1 = pg.TimeMgr.GetInstance()
		slot3 = slot0:GetUsedCount(slot0.activity) >= #slot0.activity:getConfig("config_data")

		if not slot0.beforeActivity:isEnd() and slot0.beforeActivity:getStartTime() <= slot1:GetServerTime() and slot3 then
			return slot0_0.SHOW_BEFORE_PAGE
		end
	end

	return slot0_0.SHOW_AFTER_PAGE
end

slot0_0.RefreshData = function(slot0)
	local slot1, slot3
	slot1 = getProxy(ActivityProxy)
	slot0.activity = slot1:getActivityById(slot0.activity.id) or slot0.activity
	slot0.beforeActivity = slot1:getActivityById(slot0.activity:getConfig("config_client").sub_act_id)
	slot3 = slot0:GetShowPage()

	if slot0._availablePage ~= slot3 then
		slot0._availablePage = slot3
		slot0._showPage = slot3
	end

	slot0.afterRemainCnt = math.max(slot0:GetTodayTimesByAct(slot0.activity) - slot0:GetUsedCount(slot0.activity), 0)
	slot0.beforeRemainCnt = math.max(slot0:GetTodayTimesByAct(slot0.beforeActivity) - slot0:GetUsedCount(slot0.beforeActivity), 0)

	if slot0._showPage == slot0_0.SHOW_BEFORE_PAGE then
		slot0.currentActivity = slot0.beforeActivity
		slot0.currentItemList = slot0.beforeItemList
		slot0.remainCnt = slot0.beforeRemainCnt
	elseif slot0._showPage == slot0_0.SHOW_AFTER_PAGE then
		slot0.currentActivity = slot0.activity
		slot0.currentItemList = slot0.afterItemList
		slot0.remainCnt = slot0.afterRemainCnt
	end

	slot0._index = slot0.pageIndexes[slot0._showPage] or slot0:GetIndex(slot0.currentActivity)
	slot0.pageIndexes[slot0._showPage] = slot0._index
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.goAfter, function ()
		slot0_1:SwitchPage(slot0_0.SHOW_AFTER_PAGE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBefore, function ()
		slot0_1:SwitchPage(slot0_0.SHOW_BEFORE_PAGE)
	end, SFX_PANEL)
	setText(slot0_1.notEndText, i18n("BlackSunSkinMagazinePage_tip"))
	setText(slot0_1.goBeforeMask:Find("Text"), i18n("BlackSunSkinMagazinePage_tip_readAll"))
	setText(slot0_1.awardTf:Find("get/tip/Text"), i18n("SkinMagazinePage2_tip"))
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot0_1:OnDataSetting()
	slot0_1:StopItemTweens()

	slot1 = pg.TimeMgr.GetInstance()
	slot2 = slot0_1.beforeActivity ~= nil and not slot0_1.beforeActivity:isEnd() and slot0_1.beforeActivity:getStartTime() <= slot1:GetServerTime()

	setActive(slot0_1.beforeItemList, slot0_1._showPage == slot0_0.SHOW_BEFORE_PAGE)
	setActive(slot0_1.afterItemList, slot0_1._showPage == slot0_0.SHOW_AFTER_PAGE)
	setActive(slot0_1.goAfter, slot0_1._showPage == slot0_0.SHOW_BEFORE_PAGE)
	setActive(slot0_1.goBefore, slot0_1._showPage == slot0_0.SHOW_AFTER_PAGE and slot2)
	setActive(slot0_1.goBeforeMask, slot0_1._availablePage == slot0_0.SHOW_AFTER_PAGE)
	setActive(slot0_1.notEnd, slot0_1._showPage == slot0_0.SHOW_AFTER_PAGE and not slot2)
	setActive(slot0_1.ruleBefore, slot0_1._showPage == slot0_0.SHOW_BEFORE_PAGE)
	setActive(slot0_1.ruleAfter, slot0_1._showPage == slot0_0.SHOW_AFTER_PAGE)
	slot0_1:UpdateItemList(slot0_1.currentActivity, slot0_1.currentItemList)
	slot0_1:UpdateDrop(slot0_1.currentActivity)

	if not slot0_1.playingStory then
		slot3 = {}

		slot0_1:UpdateStories(slot0_1.activity, slot3)

		if slot0_1.beforeActivity ~= nil then
			slot0_1:UpdateStories(slot0_1.beforeActivity, slot3)
		end

		if #slot3 > 0 then
			slot0_1.playingStory = true
			slot4 = pg.NewStoryMgr.GetInstance()

			slot4:SeriesPlay(slot3, function ()
				slot0_1.playingStory = false
			end)
		end
	end
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot0:RefreshData()

	if slot1 == slot0_0.SHOW_BEFORE_PAGE and slot0._availablePage ~= slot0_0.SHOW_BEFORE_PAGE then
		return
	end

	slot0._showPage = slot1

	slot0:OnUpdateFlush()
end

slot0_0.UpdateDrop = function(slot0_1, slot1_1)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = slot1_1:getConfig("config_data")[slot0_1._index]
	slot4 = slot3_1 and slot0_1.taskProxy:getTaskVO(slot3_1)

	setActive(slot0_1.awardTf, slot4 ~= nil)
	setText(slot0_1.countTf, slot0_1.remainCnt)

	if not slot4 then
		return
	end

	slot5_1 = Drop.Create(slot4:getConfig("award_display")[1])

	updateDrop(slot0_1.awardTf, slot5_1)

	slot6 = slot0_1.taskProxy:getFinishTaskById(slot3_1) ~= nil

	setActive(slot0_1.awardTf:Find("got"), slot6)
	setActive(slot0_1.awardTf:Find("get"), slot0_1.remainCnt > 0 and not slot6 and slot4:isFinish())
	onButton(slot0_1, slot0_1.awardTf:Find("get"), function ()
		local slot0
		slot0_1:RefreshData()

		slot0 = slot0_1.taskProxy:getTaskById(slot3_1)

		if slot0_1.currentActivity.id ~= slot1_1.id or slot0_1.remainCnt <= 0 or not slot0 then
			slot0_1:OnUpdateFlush()

			return
		end

		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0, function (slot0)
			local slot1, slot2, slot3
			if slot0 then
				slot1 = getProxy(ActivityProxy)
				slot2 = slot1:getActivityById(slot1_1.id)
				slot3 = slot0_1:GetUsedCount(slot2)

				if slot2.data1 ~= slot3 then
					slot2.data1 = slot3

					slot1:updateActivity(slot2)
				end

				slot0_1:RefreshData()
			end
		end)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.awardTf, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot5_1)
	end)
end

slot0_0.UpdateItemList = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12, slot13, slot15, slot16, slot17, slot18, slot19
	slot4 = slot1:getConfig("config_data")
	slot5 = slot2 == slot0_1.afterItemList and slot0_0.gotLenAfter
	slot5 = slot5 or slot0_0.gotLenBefore

	for slot9_1 = 1, slot2.childCount do
		local slot14_1
		slot10 = slot2:GetChild(slot9_1 - 1)
		slot11 = slot4[slot9_1]

		setActive(slot10, true)

		slot12 = slot10:Find("expand")
		slot13 = slot10:Find("close")
		slot14_1 = slot10:GetComponent(typeof(LayoutElement))
		slot15 = slot9_1 == slot0_1._index
		slot16 = slot14_1.preferredWidth
		slot17 = slot15 and slot12.rect.width
		slot17 = slot17 or slot13.rect.width
		slot18 = slot15 and 0 or 1
		slot12:GetComponent(typeof(Image)).raycastTarget = slot15
		slot13:GetComponent(typeof(Image)).raycastTarget = not slot15

		if not slot12.gameObject.activeSelf then
			setImageAlpha(slot12, 0)
		end

		if not slot13.gameObject.activeSelf then
			setImageAlpha(slot13, 0)
		end

		setActive(slot12, true)
		setActive(slot13, true)

		if slot3 and slot16 ~= slot17 then
			slot19 = math.abs(slot17 - slot16) / slot0_0.DURATION_PARAMETER

			table.insert(slot0_1.LTList, LeanTween.value(go(slot10), slot16, slot17, slot19):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function (slot0)
				slot14_1.preferredWidth = slot0
			end)).uniqueId)
			setImageAlpha(slot13, slot18)
			table.insert(slot0_1.LTList, LeanTween.alpha(slot12, 1 - slot18, slot19):setEase(LeanTweenType.easeOutSine).uniqueId)
		else
			slot14_1.preferredWidth = slot17

			setImageAlpha(slot13, slot18)
			setImageAlpha(slot12, 1 - slot18)
		end

		slot19 = slot10:Find("got")

		setSizeDelta(slot19, {
			x = slot15 and slot5[1] or slot5[2]
		})
		setActive(slot19, slot0_1.taskProxy:getFinishTaskById(slot11) ~= nil)
		onButton(slot0_1, slot10, function ()
			slot0_1:SelectItem(slot9_1)
		end, SFX_PANEL)
	end
end

slot0_0.SelectItem = function(slot0, slot1)
	if slot0._index == slot1 then
		return
	end

	slot0:StopItemTweens()

	slot0._index = slot1
	slot0.pageIndexes[slot0._showPage] = slot1

	slot0:UpdateItemList(slot0.currentActivity, slot0.currentItemList, true)
	slot0:UpdateDrop(slot0.currentActivity)
end

slot0_0.UpdateStories = function(slot0, slot1, slot2_1)
	local slot3, slot5, slot6, slot7, slot4_1
	slot3 = slot1:getConfig("config_client")
	slot4_1 = pg.NewStoryMgr.GetInstance()

	slot5 = function(slot0)
		local slot1, slot2
		slot2 = slot0

		if type(slot2) == "string" then
			slot0 = {
				slot0
			}
		end

		slot1 = ipairs
		slot2 = slot0 or {}

		for slot4, slot5 in slot1(slot2) do
			if not slot4_1:IsPlayed(slot5) and not table.contains(slot2_1, slot5) then
				table.insert(slot2_1, slot5)
			end
		end
	end

	slot6 = slot1:getConfig("config_data")
	slot7 = #slot6 > 0 and slot0:GetUsedCount(slot1) >= #slot6

	if slot1.id == slot0.currentActivity.id or slot7 then
		slot5(slot3.first_story)
	end

	for slot11, slot12 in ipairs(slot6) do
		if slot0.taskProxy:getFinishTaskById(slot12) and slot3.story then
			slot5(slot3.story[slot11])
		end
	end

	if slot7 then
		slot5(slot3.end_story)
	end
end

slot0_0.StopItemTweens = function(slot0)
	for slot4, slot5 in ipairs(slot0.LTList) do
		LeanTween.cancel(slot5)
	end

	slot0.LTList = {}
end

slot0_0.OnShowFlush = function(slot0)
	if slot0.activity then
		slot0:OnUpdateFlush()
	end
end

slot0_0.OnHideFlush = function(slot0)
	slot0:StopItemTweens()
end

slot0_0.OnDestroy = function(slot0)
	slot0:StopItemTweens()
end

return slot0_0
