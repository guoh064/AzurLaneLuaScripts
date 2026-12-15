local slot0_0, slot1_0
slot0_0 = class("LimitChallengeScene", import("..base.BaseUI"))
slot1_0 = LimitChallengeConst

slot0_0.getUIName = function(slot0)
	return "LimitChallengeUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"weaponframes"
	}

	table.insertto(slot1, slot0:getLimitChallengeResList())

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.getLimitChallengeResList = function(slot0)
	local slot1, slot2, slot3, slot4, slot8, slot9, slot10, slot12
	slot1 = {}
	slot2 = pg.constellation_challenge_month
	slot2 = slot2 and slot1_0.GetCurMonthConfig()

	if not slot2 then
		return slot1
	end

	slot3 = ipairs
	slot4 = slot2.stage or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = pg.expedition_constellation_challenge_template[slot7]

		if slot8 then
			table.insert(slot1, "limitchallenge/boss/" .. slot8.painting)
			table.insert(slot1, "limitchallenge/name/" .. slot8.information_icon)

			slot12 = slot8.button_style

			table.insert(slot1, "limitchallenge/btn/" .. slot12 .. "_btn_start")

			for slot12 = 1, 3 do
				table.insert(slot1, "limitchallenge/btn/" .. string.format("%d_level_%d_selected", slot8.button_style, slot12))
			end

			slot9 = ipairs
			slot10 = slot8.description or {}

			for slot12, slot13 in slot9(slot10) do
				if slot13 then
					table.insert(slot1, slot0:getBuffIconPath(slot7, slot12))
				end
			end

			table.insertto(slot1, slot0:getAwardResList(slot8.award_display and slot8.award_display[1]))
		end
	end

	return slot1
end

slot0_0.getAwardResList = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}

	if not slot1 or #slot1 == 0 then
		return slot2
	end

	slot3 = slot1[1]

	if slot3 == DROP_TYPE_ICON_FRAME then
		table.insert(slot2, "Props/icon_frame")
	elseif slot3 == DROP_TYPE_CHAT_FRAME then
		table.insert(slot2, "Props/chat_frame")
	end

	return slot2
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot1_0.SetRedPointMonth()
	slot0:updateLeftTime()
	slot0:updateToggleList()
	slot0:trigeHigestUnlockLevel()
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

slot0_0.willExit = function(slot0)
	if slot0.leftTimer then
		slot0.leftTimer:Stop()

		slot0.leftTimer = nil
	end
end

slot0_0.initData = function(slot0)
	slot0.proxy = getProxy(LimitChallengeProxy)
	slot0.levelList = {
		1,
		2,
		3
	}
	slot0.curMonth = slot1_0.GetCurMonth()
	slot0.descList = {}
	slot0.nextMonthTS = LimitChallengeConst.GetNextMonthTS()
	slot0.curLevel = 0
end

slot0_0.findUI = function(slot0)
	local slot9
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.homeBtn = slot0.blurPanel:Find("adapt/top/option")
	slot0.backBtn = slot0.blurPanel:Find("adapt/top/back_button")
	slot0.helpBtn = slot0.blurPanel:Find("adapt/top/HelpBtn")
	slot0.shareBtn = slot0.blurPanel:Find("adapt/top/ShareBtn")
	slot0.levelPanel = slot0._tf:Find("Adapt/LevelPanel")
	slot0.levelToggleList = {}
	slot0.levelToggleLockList = {}

	for slot4, slot5 in ipairs(slot0.levelList) do
		slot7 = slot0.levelPanel:Find("Level_" .. slot5)
		slot9 = slot7:Find("Lock")
		slot0.levelToggleList[slot5] = slot7:Find("Toggle")
		slot0.levelToggleLockList[slot5] = slot9
	end

	slot0.timePanel = slot0._tf:Find("Adapt/TimePanel")
	slot1 = slot0.timePanel:Find("Left/LeftTime")
	slot0.leftTipText = slot1:Find("LeftTip")
	slot0.leftDayTipText = slot1:Find("DayTip")
	slot0.leftDayValueText = slot1:Find("DayValue")
	slot0.leftTimeValueText = slot1:Find("TimeValue")
	slot0.passTimeValueText = slot0.timePanel:Find("Challenge/Value")

	setText(slot0.leftTipText, i18n("time_remaining_tip"))
	setText(slot0.leftDayTipText, i18n("word_date"))

	slot0.iconContainer = slot0._tf:Find("Adapt/DescPanel/ScrollView/Viewport/Container")
	slot0.iconTpl = slot0._tf:Find("Adapt/DescPanel/IconTpl")
	slot2 = slot0._tf:Find("Adapt/Award")
	slot0.awardIconTF = slot2:Find("IconTpl")
	slot0.awardGotTF = slot2:Find("Got")
	slot0.startBtn = slot0._tf:Find("Adapt/StartBtn")
	slot0.bgImg = slot0._tf:Find("BG")
	slot0.nameImg = slot0.timePanel:Find("Left")
	slot0.debugPanel = slot0._tf:Find("Adapt/Debug")
	slot0.debugText = slot0.debugPanel:Find("Text")
end

slot0_0.addListener = function(slot0_1)
	local slot1, slot5, slot4_1
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	print("-----------", tostring(slot0_1.backBtn))
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.challenge_help.tip
		})
	end, SFX_PANEL)

	slot4_1 = function()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeChallenge)
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.shareBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.levelToggleList) do
		onToggle(slot0_1, slot5, function ()
			slot0_1.curLevel = slot4_1

			slot0_1:updatePassTime()
			slot0_1:updateAward()
			slot0_1:updateDescPanel()
			slot0_1:updateBossImg()
			slot0_1:updateDebug()
		end, SFX_CONFIRM, SFX_CANCEL)
	end

	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:emit(slot1_0.OPEN_PRE_COMBAT_LAYER, {
			stageID = slot1_0.GetStageIDByLevel(slot0_1.curLevel)
		})
	end, SFX_PANEL)

	slot0_1.iconUIItemList = UIItemList.New(slot0_1.iconContainer, slot0_1.iconTpl)
	slot1 = slot0_1.iconUIItemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot9
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("Icon")
			slot1 = slot1 + 1

			if slot0_1.descList[slot1] ~= false then
				local slot5_2, slot6_2, slot7_2, slot8_2
				slot5_2 = slot0_1
				slot5_2, slot6_2 = slot5_2:getBuffIconPath(slot1_0.GetChallengeIDByLevel(slot0_1.curLevel), slot1)

				setImageSprite(slot3, LoadSprite(slot5_2, slot6_2))

				slot7_2 = slot0_1.descList[slot1][1]
				slot8_2 = slot0_1.descList[slot1][2]
				slot9 = {}

				table.insert(slot9, {
					info = slot7_2
				})
				table.insert(slot9, {
					info = slot8_2
				})
				onButton(slot0_1, slot3, function ()
					local slot0
					slot0 = pg.MsgboxMgr.GetInstance()

					slot0:ShowMsgBox({
						hideNo = true,
						type = MSGBOX_TYPE_DROP_ITEM,
						name = slot7_2,
						content = slot8_2,
						iconPath = {
							slot5_2,
							slot6_2
						}
					})
				end, SFX_PANEL)
			end
		end
	end)
end

slot0_0.updateDebug = function(slot0)
	local slot5, slot9, slot10, slot12
	slot9 = tostring(slot1_0.GetChallengeIDByLevel(slot0.curLevel))
	slot10 = tostring
	slot5 = string.format([[
 月份: %s 
 选择难度: %s 
 选择挑战ID: %s 
 选择关卡ID: %s 
]], tostring(slot0.curMonth), tostring(slot0.curLevel), slot9, slot10(slot1_0.GetStageIDByLevel(slot0.curLevel)))

	for slot9, slot10 in ipairs(slot0.levelList) do
		slot5 = slot5 .. (" 难度" .. slot10 .. "奖励:" .. (slot0.proxy:isAwardedByChallengeID(LimitChallengeConst.GetChallengeIDByLevel(slot10)) and "已领取" or "未领取") .. "\n")
	end

	for slot9, slot10 in ipairs(slot0.levelList) do
		slot12 = slot0.proxy:getPassTimeByChallengeID(LimitChallengeConst.GetChallengeIDByLevel(slot10))
		slot5 = slot5 .. (" 难度" .. slot10 .. "时间:" .. (slot12 and slot12 or "没有记录") .. "\n")
	end

	setText(slot0.debugText, slot5)
end

slot0_0.updateToggleList = function(slot0)
	slot1 = slot0:getHigestUnlockLevel()

	for slot5, slot6 in ipairs(slot0.levelToggleLockList) do
		slot7 = slot1 < slot5

		setActive(slot6, slot7)
		setActive(slot0.levelToggleList[slot5], not slot7)
	end
end

slot0_0.updateLeftTime = function(slot0_1)
	local slot4, slot3_1
	if slot0_1.leftTimer then
		slot0_1.leftTimer:Stop()

		slot0_1.leftTimer = nil
	end

	slot3_1 = slot0_1.nextMonthTS - pg.TimeMgr.GetInstance():GetServerTime()

	if slot3_1 > 0 then
		if slot0_1.leftTimer then
			slot0_1.leftTimer:Stop()

			slot0_1.leftTimer = nil
		end

		slot4 = function()
			local slot0, slot1, slot2, slot3
			if slot3_1 <= 0 and slot0_1.leftTimer then
				slot0_1.leftTimer:Stop()

				slot0_1.leftTimer = nil
			end

			slot0, slot1, slot2, slot3 = pg.TimeMgr.GetInstance():parseTimeFrom(slot3_1)

			setText(slot0_1.leftDayValueText, slot0)
			setText(slot0_1.leftTimeValueText, string.format("%02d:%02d:%02d", slot1, slot2, slot3))

			slot3_1 = slot3_1 - 1
		end

		slot0_1.leftTimer = Timer.New(slot4, 1, -1)

		slot0_1.leftTimer:Start()
		slot4()
	end
end

slot0_0.updateBossImg = function(slot0)
	local slot2, slot3, slot4, slot7, slot9, slot13, slot15
	slot2 = pg.expedition_constellation_challenge_template[slot1_0.GetChallengeIDByLevel(slot0.curLevel)]
	slot3 = slot2.painting
	slot4 = slot2.information_icon

	setImageSprite(slot0.bgImg, LoadSprite("limitchallenge/boss/" .. slot3, slot3))
	setImageSprite(slot0.nameImg, LoadSprite("limitchallenge/name/" .. slot4, slot4), true)

	slot7 = slot2.button_style .. "_btn_start"
	slot13 = slot7

	setImageSprite(slot0.startBtn, LoadSprite("limitchallenge/btn/" .. slot7, slot13), true)

	slot9 = "%d_level_%d_selected"

	for slot13, slot14 in ipairs(slot0.levelList) do
		slot15 = string.format(slot9, slot2.button_style, slot14)

		setImageSprite(slot0.levelToggleList[slot14]:Find("Selected"), LoadSprite("limitchallenge/btn/" .. slot15, slot15), true)
	end
end

slot0_0.updateDescPanel = function(slot0)
	local slot4
	slot0.descList = {}
	slot0.descList = pg.expedition_constellation_challenge_template[slot1_0.GetChallengeIDByLevel(slot0.curLevel)].description
	slot4 = 3 - #slot0.descList

	if slot4 > 0 then
		for slot8 = 1, slot4 do
			table.insert(slot0.descList, false)
		end
	end

	slot0.iconUIItemList:align(#slot0.descList)
end

slot0_0.updatePassTime = function(slot0)
	local slot2
	slot2 = slot0.proxy:getPassTimeByChallengeID(LimitChallengeConst.GetChallengeIDByLevel(slot0.curLevel))
	slot2 = slot2 or 0

	setText(slot0.passTimeValueText, string.format("%02d:%02d", math.floor(slot2 / 60), math.floor(slot2 % 60)))
end

slot0_0.updateAward = function(slot0_1)
	local slot1, slot2
	slot1 = LimitChallengeConst.GetChallengeIDByLevel(slot0_1.curLevel)
	slot2 = pg.expedition_constellation_challenge_template[slot1].award_display[1]

	setActive(slot0_1.awardGotTF, slot0_1.proxy:isAwardedByChallengeID(slot1))

	if slot2 and #slot2 > 0 then
		local slot4_1
		slot4_1 = {
			type = slot2[1],
			id = slot2[2],
			count = slot2[3] or 1
		}

		updateDrop(slot0_1.awardIconTF, slot4_1)
		onButton(slot0_1, slot0_1.awardIconTF, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot4_1)
		end, SFX_PANEL)
		setActive(slot0_1.awardIconTF, true)

		return
	end

	setActive(slot0_1.awardIconTF, false)
end

slot0_0.trigeHigestUnlockLevel = function(slot0)
	triggerToggle(slot0.levelToggleList[slot0:getHigestUnlockLevel()], true)
end

slot0_0.onReqInfo = function(slot0)
	slot0:initData()
	slot0:updateLeftTime()
	slot0:updateToggleList()
	slot0:trigeHigestUnlockLevel()
end

slot0_0.getHigestUnlockLevel = function(slot0)
	local slot1, slot6
	slot1 = #slot0.levelList

	for slot5 = slot1, 1, -1 do
		slot6 = slot0.levelList[slot5]

		if slot0.proxy:isLevelUnlock(slot6) then
			return slot6
		end
	end
end

slot0_0.getBuffIconPath = function(slot0, slot1, slot2)
	slot4 = string.format("%s_%d", pg.expedition_constellation_challenge_template[slot1].painting, slot2)

	return "limitchallenge/icon/" .. slot4, slot4
end

return slot0_0
