local slot0_0
slot0_0 = class("SenrankaguraTrainScene", import("..base.BaseUI"))
slot0_0.optionsPath = {
	"top/btn_home"
}
slot0_0.ACT_ID = ActivityConst.SENRANKAGURA_TRAIN_ACT_ID
slot0_0.SCROLL_OFFSET = 4.13
slot0_0.DIALOG_TIME = 0.5
slot0_0.DEFAULT_DIALOG_TIME = 4

slot0_0.getUIName = function(slot0)
	return "SenrankaguraTrainUI"
end

slot0_0.init = function(slot0)
	slot0:InitData()
	slot0:InitTF()
end

slot0_0.InitTF = function(slot0)
	slot0.top = slot0._tf:Find("top")
	slot0.buttonAward = slot0.top:Find("btn_award")
	slot0.buttonBack = slot0.top:Find("btn_back")
	slot0.buttonHelp = slot0.top:Find("btn_help")
	slot0.ptText = slot0.top:Find("pt/Text")
	slot0.main = slot0._tf:Find("main")
	slot0.tachie = slot0.main:Find("group_left/group/tachie")
	slot0.dialog = slot0.main:Find("group_left/group/dialog")
	slot0.attrGroup = slot0.main:Find("attr")
	slot0.scroll = slot0.main:Find("scroll")
	slot0.window = slot0._tf:Find("window")
	slot0.levelWindow = slot0.window:Find("level_window")
	slot0.levelPtText = slot0.levelWindow:Find("pt/Text")
	slot0.levelBg = slot0.levelWindow:Find("bg")
	slot0.levelWindowConfirmButton = slot0.levelBg:Find("btn_confirm")
	slot0.levelWindowCancelButton = slot0.levelBg:Find("btn_cancel")
	slot0.levelTip = slot0.levelBg:Find("tip")
	slot0.levelAttrGroup = slot0.levelBg:Find("attr")
	slot0.awardWindow = slot0.window:Find("award_window")
	slot0.awardContent = slot0.awardWindow:Find("bg/mask/content")
	slot0.awardItem = slot0.awardWindow:Find("bg/mask/item")
	slot0.showWindow = slot0.window:Find("show_window")
	slot0.showSkipButton = slot0.showWindow:Find("bg/btn_skip")
	slot0.spine = slot0.showWindow:Find("bg/spine")
	slot0.testLevel = slot0.top:Find("testlevel")
	slot0.testAward = slot0.top:Find("testaward")
end

slot0_0.InitData = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityById(slot0_0.ACT_ID)
	slot0.ptCount = slot0.activity.data1
	slot0.attrLevel = slot0.activity.data1_list
	slot0.awardGotList = slot0.activity.data2_list
	slot0.ptDemand = pg.activity_event_pt_consume[1].target
	slot0.rewardList = pg.activity_event_pt_consume[1].reward_display
	slot0.showList = slot0.activity:getConfig("config_client").show_list
	slot0.wordsKey = slot0.activity:getConfig("config_client").words_key
	slot0.standAnim = slot0.activity:getConfig("config_client").stand_anim
end

slot0_0.InitButton = function(slot0_1)
	local slot4, slot5, slot6, slot7
	for slot4_1 = 1, slot0_1.attrGroup.childCount do
		slot7 = slot0_1.attrGroup

		onButton(slot0_1, slot7:GetChild(slot4_1 - 1), function ()
			local slot0
			if slot0_1.attrLevel[slot4_1] > 1 then
				return
			end

			slot0_1.currentAttr = slot4_1

			setActive(slot0_1.levelWindow, true)
			eachChild(slot0_1.levelAttrGroup, function (slot0)
				setActive(slot0, false)
			end)
			setActive(slot0_1.levelAttrGroup:GetChild(slot4_1 - 1), true)

			slot0 = slot0_1.attrLevel[slot4_1] + 1

			setText(slot0_1.levelTip, i18n("senran_pt_consume_tip", slot0_1.ptDemand[slot4_1][slot0], slot0))
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.levelWindowConfirmButton, function ()
		local slot0, slot2
		slot0 = slot0_1.currentAttr
		slot2 = slot0_1.ptDemand[slot0][slot0_1.attrLevel[slot0] + 1]

		if slot0_1.ptCount < slot2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("senran_pt_not_enough"))
		else
			slot0_1:emit(SenrankaguraTrainMediator.LEVEL_UP, {
				cmd = 2,
				id = slot0_0.ACT_ID,
				arg1 = slot0,
				cost = slot2,
				arg_list = {
					slot0_1.lvTotal + 1
				}
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.levelWindowCancelButton, function ()
		setActive(slot0_1.levelWindow, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.buttonBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.buttonHelp, function ()
		local slot0, slot1
		slot0 = i18n("senran_pt_help")
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buttonAward, function ()
		local slot0
		slot0 = 0

		for slot4 = 1, #slot0_1.rewardList do
			if not table.contains(slot0_1.awardGotList, slot4) then
				slot0 = slot4 - 1

				break
			end
		end

		if slot0 ~= 0 then
			scrollTo(slot0_1.awardContent, nil, 1 - slot0 / (#slot0_1.rewardList - slot0_0.SCROLL_OFFSET))
		end

		setActive(slot0_1.awardWindow, true)
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1.awardWindow, "black"), function ()
		setActive(slot0_1.awardWindow, false)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.levelWindow, "black"), function ()
		setActive(slot0_1.levelWindow, false)
	end, SFX_CANCEL)

	slot4 = function()
		setActive(slot0_1.showWindow, false)
		slot0_1:GetAward(slot0_1.awardList)
	end

	onButton(slot0_1, slot0_1.showSkipButton, slot4, SFX_CANCEL)

	for slot4 = 1, slot0_1.tachie.childCount do
		slot5 = slot0_1.tachie
		slot5 = slot5:GetChild(slot4 - 1)

		onButton(slot0_1, slot5, function ()
			local slot1
			if not slot0_1.tachieClickable then
				return
			end

			slot1 = slot0_1

			slot1:ShowDialog(math.random(2, 4), function ()
				slot0_1.tachieClickable = false
			end)
		end, SFX_PANEL)
		setActive(slot5, false)

		if PLATFORM_CODE ~= PLATFORM_CH then
			slot6 = findTF(slot5, "Image")

			if slot6 then
				setActive(slot6, false)
			end
		end
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot7
	slot0_1:InitButton()

	slot0_1.taskList = UIItemList.New(slot0_1.awardContent, slot0_1.awardItem)

	slot0_1.taskList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot1, slot2)
		end
	end)

	slot1 = math.random(slot0_1.tachie.childCount)

	setActive(slot0_1.tachie:GetChild(slot1 - 1), true)

	slot0_1.wordsGroup = pg.gametip[slot0_1.wordsKey[slot1]].tip
	slot2 = {}

	for slot6_1 = 1, #slot0_1.standAnim do
		table.insert(slot2, slot6_1)
	end

	shuffle(slot2)

	for slot6_1 = 1, slot0_1.scroll.childCount do
		slot7 = PoolMgr.GetInstance()

		slot7:GetSpineChar(slot0_1.standAnim[slot2[slot6_1]], false, function (slot0)
			slot0.transform.localScale = Vector3.one

			slot0.transform:SetParent(slot0_1.scroll:GetChild(slot6_1 - 1), false)
			slot0:GetComponent(typeof(SpineAnimUI)):SetAction("stand2", 0)
		end)
	end

	slot0_1:ShowDialog(1, function ()
		slot0_1.tachieClickable = false
	end)
	slot0_1:UpdateFlush()
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5_1
	slot1 = slot1 + 1
	slot3 = slot2:Find("IconTpl")

	setText(findTF(slot2, "title"), "PHASE" .. slot1)

	slot4 = slot0_1.rewardList[slot1]
	slot5_1 = {
		type = slot4[1],
		id = slot4[2],
		count = slot4[3]
	}

	updateDrop(slot3, slot5_1)
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot5_1)
	end, SFX_PANEL)
	setText(slot2:Find("progress"), i18n("senran_pt_rank", slot1))
	setActive(slot2:Find("mask"), table.contains(slot0_1.awardGotList, slot1))
end

slot0_0.ShowDialog = function(slot0_1, slot1, slot2)
	local slot5, slot7
	slot0_1.LTList = {}

	if slot2 then
		slot2()
	end

	setText(findTF(slot0_1.dialog, "Text"), slot0_1.wordsGroup[slot1][2])
	setLocalScale(slot0_1.dialog, {
		z = 0,
		x = 0,
		y = 0
	})

	slot7 = LeanTween.scale(slot0_1.dialog, Vector3.New(1, 1, 1), slot0_0.DIALOG_TIME)

	table.insert(slot0_1.LTList, slot7:setEase(LeanTweenType.easeOutSine).uniqueId)

	slot5 = pg.CriMgr.GetInstance()

	slot5:PlaySoundEffect_V3("event:/cv/" .. slot0_1.wordsGroup[slot1][1], function (slot0)
		local slot1
		slot0_1.playSoundInfo = slot0
		slot1 = slot0_0.DEFAULT_DIALOG_TIME

		if slot0 then
			slot1 = slot0:GetLength() * 0.001 - slot0_0.DIALOG_TIME
		end

		table.insert(slot0_1.LTList, LeanTween.delayedCall(go(slot0_1.dialog), slot1, System.Action(function ()
			slot0_1:HideDialog()
		end)).uniqueId)
	end)
end

slot0_0.HideDialog = function(slot0_1)
	local slot3
	slot3 = LeanTween.scale(slot0_1.dialog, Vector3.New(0, 0, 0), slot0_0.DIALOG_TIME)
	slot3 = slot3:setEase(LeanTweenType.easeOutSine)

	table.insert(slot0_1.LTList, slot3:setOnComplete(System.Action(function ()
		slot0_1.tachieClickable = true
	end)).uniqueId)
end

slot0_0.LevelUp = function(slot0_1, slot1_1)
	slot0_1.awardList = slot1_1

	setActive(slot0_1.levelWindow, false)
	setActive(slot0_1.showWindow, true)
	slot0_1:UpdateFlush()
	slot0_1:SetAnim(slot0_1.spine, slot0_1.showList[slot0_1.currentAttr][slot0_1.attrLevel[slot0_1.currentAttr]], function ()
		setActive(slot0_1.showWindow, false)
		slot0_1:GetAward(slot1_1)
	end)
end

slot0_0.GetAward = function(slot0_1, slot1)
	slot0_1:emit(BaseUI.ON_ACHIEVE, slot1, function ()
		slot0_1.awardList = nil

		slot0_1:ShowDialog(5, function ()
			slot0_1.tachieClickable = false

			if slot0_1.playSoundInfo and slot0_1.playSoundInfo.channelPlayer ~= nil then
				pg.CriMgr.GetInstance():StopPlaybackInfoForce(slot0_1.playSoundInfo)
			end

			for slot3, slot4 in pairs(slot0_1.LTList) do
				LeanTween.cancel(slot4)
			end
		end)
	end)
	slot0_1:UpdateFlush()
end

slot0_0.UpdateFlush = function(slot0_1)
	local slot1
	slot0_1.activity = getProxy(ActivityProxy):getActivityById(slot0_0.ACT_ID)
	slot0_1.ptCount = slot0_1.activity.data1
	slot0_1.attrLevel = slot0_1.activity.data1_list
	slot0_1.awardGotList = slot0_1.activity.data2_list
	slot0_1.lvTotal = 0

	for slot4, slot5 in pairs(slot0_1.attrLevel) do
		slot0_1.lvTotal = slot0_1.lvTotal + slot5
	end

	setText(slot0_1.ptText, slot0_1.ptCount)
	setText(slot0_1.levelPtText, slot0_1.ptCount)

	slot1 = function(slot0, slot1)
		local slot6, slot7
		for slot5 = 1, slot0.childCount do
			slot6 = slot0:GetChild(slot5 - 1)

			eachChild(slot6, function (slot0)
				setActive(slot0, false)
			end)

			slot7 = slot0_1.attrLevel[slot5]

			setActive(slot6:GetChild(slot7), true)

			if slot1 and slot7 < 2 and slot0_1.ptDemand[slot5][slot7 + 1] <= slot0_1.ptCount then
				setActive(findTF(slot6, "red"), true)
			end
		end
	end

	slot1(slot0_1.attrGroup, true)
	slot1(slot0_1.levelAttrGroup, false)
	slot0_1.taskList:align(#slot0_1.rewardList)
end

slot0_0.SetAnim = function(slot0, slot1, slot2, slot3_1)
	local slot4_1
	slot4_1 = slot1:GetComponent(typeof(SpineAnimUI))

	slot4_1:SetActionCallBack(nil)
	slot4_1:SetAction(slot2, 0)
	slot4_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot4_1:SetActionCallBack(nil)

			if slot3_1 then
				slot3_1()
			end
		end
	end)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.LTList) do
		LeanTween.cancel(slot5)
	end
end

slot0_0.IsShowRed = function()
	local slot0, slot2, slot3
	slot0 = getProxy(ActivityProxy):getActivityById(slot0_0.ACT_ID)
	slot2 = pg.activity_event_pt_consume[1].target
	slot3 = slot0.data1

	for slot7, slot8 in pairs(slot0.data1_list) do
		if slot8 < 2 and slot2[slot7][slot8 + 1] <= slot3 then
			return true
		end
	end

	return false
end

return slot0_0
