local slot0_0
slot0_0 = class("VotingResulitAwardPage", import(".TemplatePage.SkinMagazineTemplatePage"))
slot0_0.EXPAND_WIDTH = 973
slot0_0.CLOSE_WIDTH = 216
slot0_0.DURATION_PARAMETER = 2500

slot0_0.OnInit = function(slot0)
	slot0.items = slot0._tf:Find("AD/items")
	slot0.dicLT = {}
end

slot0_0.OnDataSetting = function(slot0_1)
	local slot1
	slot0_1.taskProxy = getProxy(TaskProxy)
	slot0_1.taskList = slot0_1.activity:getConfig("config_data")
	slot0_1.totalCnt = #slot0_1.taskList
	slot0_1.usedCnt = underscore.reduce(slot0_1.taskList, 0, function (slot0, slot1)
		return slot0 + (slot0_1.taskProxy:getFinishTaskById(slot1) and 1 or 0)
	end)

	if slot0_1.activity:getData1() ~= slot0_1.usedCnt then
		slot1 = slot0_1.activity
		slot1.data1 = slot0_1.usedCnt

		getProxy(ActivityProxy):updateActivity(slot1)

		return true
	end

	slot1 = pg.TimeMgr.GetInstance()
	slot0_1.unlockCnt = (slot1:DiffDay(slot0_1.activity:getStartTime(), slot1:GetServerTime()) + 1) * slot0_1.activity:getConfig("config_id")
	slot0_1.unlockCnt = math.min(slot0_1.unlockCnt, slot0_1.totalCnt)
	slot0_1.remainCnt = slot0_1.totalCnt <= slot0_1.usedCnt and 0 or slot0_1.unlockCnt - slot0_1.usedCnt
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot6, slot14
	slot0_1.usedCnt = slot0_1.activity:getData1()

	for slot4_1, slot5 in ipairs(slot0_1.taskList) do
		local slot7_1, slot8_1
		slot6 = slot0_1.items:GetChild(slot4_1 - 1)

		onButton(slot0_1, slot6:Find("close"), function ()
			if slot0_1.index == slot4_1 then
				return
			end

			slot0_1:UpdateDisplay(slot4_1)
		end, SFX_PANEL)

		slot7_1 = slot0_1.taskProxy:getTaskVO(slot5)
		slot8_1 = Drop.Create(slot7_1:getConfig("award_display")[1])

		for slot12, slot13 in ipairs({
			"close",
			"expand"
		}) do
			slot14 = slot6:Find(slot13 .. "/IconTpl")

			updateDrop(slot14, slot8_1)
			setText(slot14:Find("get/tip/Text"), i18n("voting_page_reward"))
			onButton(slot0_1, slot14, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot8_1)
			end, SFX_PANEL)
			onButton(slot0_1, slot14:Find("get"), function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot7_1)
			end, SFX_CONFIRM)
		end
	end

	slot0_1:UpdateDisplay(1)

	slot1 = slot0_1.activity:getConfig("config_client").firstStory

	if slot1 then
		playStory(slot1)
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot6, slot12
	for slot4, slot5 in ipairs(slot0.taskList) do
		slot6 = slot0.taskProxy:getTaskVO(slot5)

		for slot10, slot11 in ipairs({
			"close",
			"expand"
		}) do
			slot12 = slot0.items:GetChild(slot4 - 1):Find(slot11 .. "/IconTpl")

			setActive(slot12:Find("get"), slot0.remainCnt > 0 and not slot6:isReceive())
			setActive(slot12:Find("got"), slot6:isReceive())
		end
	end
end

slot0_0.UpdateDisplay = function(slot0_1, slot1)
	local slot8
	slot0_1.index = slot1

	for slot5_1 = 1, #slot0_1.taskList do
		local slot6_1, slot7_1
		slot6_1 = slot0_1.items:GetChild(slot5_1 - 1)
		slot7_1 = slot6_1:GetComponent(typeof(LayoutElement))

		setActive(slot6_1:Find("expand/IconTpl"), slot5_1 == slot0_1.index)

		slot7_1.flexibleWidth = slot5_1 == slot0_1.index and 1 or -1

		if slot5_1 == slot0_1.index then
			slot7_1.preferredWidth = slot0_0.EXPAND_WIDTH

			setActive(slot6_1:Find("close"), false)
		else
			slot8 = {}

			if slot7_1.preferredWidth ~= slot0_0.CLOSE_WIDTH then
				if slot0_1.dicLT[slot5_1] then
					LeanTween.cancel(slot0_1.dicLT[slot5_1])

					slot0_1.dicLT[slot5_1] = nil
				end

				table.insert(slot8, function (slot0)
					slot0_1.dicLT[slot5_1] = LeanTween.value(go(slot6_1), slot7_1.preferredWidth, slot0_1.CLOSE_WIDTH, math.abs(slot7_1.preferredWidth - slot0_1.CLOSE_WIDTH) / slot0_1.DURATION_PARAMETER):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function (slot0)
						slot7_1.preferredWidth = slot0
					end)):setOnComplete(System.Action(slot0)).uniqueId
				end)
			end

			seriesAsync(slot8, function ()
				slot0_1.dicLT[slot5_1] = nil

				setActive(slot6_1:Find("close"), true)
			end)
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.dicLT) do
		LeanTween.cancel(slot5)
	end
end

return slot0_0
