local slot0_0
slot0_0 = class("CygnetBathrobePage", import("...base.BaseActivityPage"))
slot0_0.MAX_COUNT = 7

slot0_0.OnInit = function(slot0)
	slot0.drawBtn = slot0._tf:Find("DrawBtn")
	slot0.resultTF = slot0._tf:Find("ResultImg")
	slot0.resultImgLittle = slot0.resultTF:Find("Little")
	slot0.resultImgMiddle = slot0.resultTF:Find("Middle")
	slot0.resultImgBig = slot0.resultTF:Find("Big")
	slot0.progressTF = slot0._tf:Find("Progress")
	slot0.progressText = slot0._tf:Find("Progress/ProgressText")
	slot0.gotImg = slot0._tf:Find("GotImg")
	slot0.awardPanel = slot0._tf:Find("AwardPanel")
	slot0.itemTpl = slot0.awardPanel:Find("itemTpl")
	slot0.resultTextTF = slot0.awardPanel:Find("ResultImg")
	slot0.resultTextLittle = slot0.awardPanel:Find("ResultImg/Little")
	slot0.resultTextMiddle = slot0.awardPanel:Find("ResultImg/Middle")
	slot0.resultTextBig = slot0.awardPanel:Find("ResultImg/Big")
	slot0.itemTplContainer = slot0.awardPanel:Find("AwardList")
	slot0.animTF = slot0._tf:Find("Anim")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.progressNum = slot0.activity.data1
	slot0.resultNum = slot0.activity.data2
	slot0.awardDayList = slot0.activity.data1_list
	slot0.isFinished = slot0_0.MAX_COUNT < slot0.progressNum
	slot0.isAvailable = slot0.resultNum <= 0
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.drawBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.drawBtn, slot0_1.isAvailable)
	setActive(slot0_1.resultTF, not slot0_1.isAvailable)

	if not slot0_1.isAvailable then
		for slot4 = 1, slot0_1.resultTF.childCount do
			setActive(slot0_1.resultTF:GetChild(slot4 - 1), slot4 == slot0_1.resultNum)
		end
	end

	setActive(slot0_1.progressTF, not slot0_1.isFinished)
	setActive(slot0_1.gotImg, slot0_1.isFinished)

	if not slot0_1.isFinished then
		setText(slot0_1.progressText, slot0_1.progressNum .. "/" .. slot0_0.MAX_COUNT)
	end

	slot1 = slot0_1.activity:getConfig("config_data")[2]

	if slot1 then
		for slot5, slot6 in ipairs(_.filter(slot1, function (slot0)
			for slot4, slot5 in ipairs(slot0_1.activity.data1_list) do
				if slot5 == slot0[1] then
					return false
				end
			end

			return true
		end)) do
			if slot0_1.progressNum == slot6[1] then
				slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
					cmd = 2,
					activity_id = slot0_1.activity.id,
					arg1 = slot6[1]
				})

				return
			end
		end
	end
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.showLotteryAwardResult = function(slot0_1, slot1_1, slot2_1, slot3_1)
	GetComponent(slot0_1.animTF, typeof(DftAniEvent)):SetEndEvent(function (slot0)
		local slot6
		setActive(slot0_1.animTF, false)
		setActive(slot0_1.awardPanel, true)

		for slot4 = 1, slot0_1.resultTextTF.childCount do
			setActive(slot0_1.resultTextTF:GetChild(slot4 - 1), slot4 == slot2_1)
		end

		removeAllChildren(slot0_1.itemTplContainer)

		for slot4, slot5 in ipairs(slot1_1) do
			local slot7_2
			slot6 = cloneTplTo(slot0_1.itemTpl, slot0_1.itemTplContainer)
			slot7_2 = {
				type = slot5.type,
				id = slot5.id,
				count = slot5.count
			}

			updateDrop(slot6, slot7_2)
			onButton(slot0_1, slot6, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot7_2)
			end, SFX_PANEL)
		end

		slot0_1:emit(ActivityMainScene.LOCK_ACT_MAIN, false)
		slot3_1()
		onButton(slot0_1, slot0_1.awardPanel, function ()
			setActive(slot0_1.awardPanel, false)
		end)
	end)
	setActive(slot0_1.animTF, true)
	slot0_1:emit(ActivityMainScene.LOCK_ACT_MAIN, true)
end

slot0_0.IsTip = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.CYGNET_BATHROBE_PAGE_ID)

	if slot0 and not slot0:isEnd() then
		return slot0.data2 <= 0
	end
end

return slot0_0
