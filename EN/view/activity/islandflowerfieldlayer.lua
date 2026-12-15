local slot0, slot1_0
slot0 = class("IslandFlowerFieldLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "IslandFlowerFieldUI"
end

slot0.setActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0.init = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot9, slot1_1
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:BlurPanel(slot0_1._tf)

	slot1_1 = slot0_1._tf
	slot1_1 = slot1_1:Find("Text")

	setText(slot1_1, i18n("islandnode_tips6"))

	slot2 = slot1_1:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function ()
		setActive(slot1_1, false)
	end)

	slot2 = slot0_1._tf
	slot0_1.rtChars = slot2:Find("chars")
	slot2 = slot0_1.rtChars
	slot0_1.rtShip = slot2:GetChild(math.random(slot0_1.rtChars.childCount) - 1)
	slot0_1.contextData.shipConfigId = tonumber(slot0_1.rtShip.name)

	eachChild(slot0_1.rtChars, function (slot0)
		setActive(slot0, slot0 == slot0_1.rtShip)
	end)

	slot0_1.fieldList = {}
	slot0_1.posList = {}
	slot3 = slot0_1._tf

	eachChild(slot3:Find("field"), function (slot0)
		eachChild(slot0, function (slot0)
			table.insert(slot0_1.fieldList, slot0)
			table.insert(slot0_1.posList, slot0_1.rtChars:InverseTransformPoint(slot0.position))
		end)
	end)

	slot2 = slot0_1._tf
	slot0_1.rtField = slot2:Find("field")
	slot2 = slot0_1._tf
	slot0_1.rtBtnGet = slot2:Find("btn_get")
	slot4 = slot0_1._tf

	slot5 = function()
		slot0_1:closeView()
	end

	slot6 = SFX_CANCEL

	onButton(slot0_1, slot4:Find("btn_back"), slot5, slot6)

	for slot5, slot6 in ipairs({
		"click",
		"click_lock"
	}) do
		slot9 = slot0_1.rtBtnGet

		onButton(slot0_1, slot9:Find(slot6), function ()
			if slot0_1.timer then
				setActive(slot1_1, true)

				return
			end

			slot0_1:emit(IslandFlowerFieldMediator.GET_FLOWER_AWARD, false)
		end, SFX_CONFIRM)
	end
end

slot0.refreshDisplay = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = pg.TimeMgr.GetInstance()
	slot2 = slot1_1:GetTimeToNextTime(math.max(slot0_1.activity.data1, slot0_1.activity.data2)) <= slot1_1:GetServerTime()

	setActive(slot0_1.rtBtnGet:Find("click"), slot2)
	setActive(slot0_1.rtBtnGet:Find("click_lock"), not slot2)

	for slot6, slot7 in ipairs(slot0_1.fieldList) do
		triggerToggle(slot7, slot2)
	end

	if slot2 then
		setText(slot0_1.rtBtnGet:Find("time/Text"), slot1_1:DescCDTime(0))
	else
		local slot3_1, slot4_1
		slot3_1 = slot1_1:GetTimeToNextTime() - slot1_1:GetServerTime()
		slot4_1 = 0
		slot0_1.timer = Timer.New(function ()
			if slot4_1 < slot3_1 then
				slot4_1 = slot4_1 + 1

				setText(slot0_1.rtBtnGet:Find("time/Text"), slot1_1:DescCDTime(slot3_1 - slot4_1))
			else
				slot0_1.timer:Stop()

				slot0_1.timer = nil

				slot0_1:refreshDisplay()
			end
		end, 1, slot3_1)

		slot0_1.timer.func()
		slot0_1.timer:Start()
	end
end

slot0.didEnter = function(slot0)
	slot1 = pg.TimeMgr.GetInstance()

	if slot1:GetServerTime() - slot1:GetTimeToNextTime(math.max(slot0.activity.data1, slot0.activity.data2)) < 86400 then
		slot0:refreshDisplay()
	else
		slot0:emit(IslandFlowerFieldMediator.GET_FLOWER_AWARD, true)
	end

	slot0:DoCharAction()
end

slot1_0 = 50

slot0.DoCharAction = function(slot0_1)
	local slot4, slot1_1, slot2_1
	slot1_1 = slot0_1.posList[math.random(#slot0_1.posList)]
	slot2_1 = slot1_1 - slot0_1.rtShip.anchoredPosition3D

	if slot2_1:SqrMagnitude() <= 0 then
		return slot0_1:DoCharAction()
	end

	slot2_1.x = slot2_1.x - (slot2_1.x < 0 and -1 or 1) * 100
	slot4 = {}

	table.insert(slot4, function (slot0)
		SetAction(slot0_1.rtShip, "jiaoshui_walk")
		setLocalScale(slot0_1.rtShip, {
			x = (slot2_1.x < 0 and -1 or 1) * math.abs(slot0_1.rtShip.localScale.x)
		})

		slot0_1.charLT = LeanTween.move(slot0_1.rtShip, slot0_1.rtShip.anchoredPosition3D + slot2_1, slot2_1:Magnitude() / slot1_0):setOnComplete(System.Action(slot0)).uniqueId
	end)
	table.insert(slot4, function (slot0)
		slot2_1 = slot1_1 - slot0_1.rtShip.anchoredPosition3D

		SetAction(slot0_1.rtShip, "jiaoshui", false)
		setLocalScale(slot0_1.rtShip, {
			x = (slot2_1.x < 0 and -1 or 1) * math.abs(slot0_1.rtShip.localScale.x)
		})

		slot0_1.charLT = LeanTween.delayedCall(3, System.Action(slot0)).uniqueId
	end)
	table.insert(slot4, function (slot0)
		SetAction(slot0_1.rtShip, "jiaoshui_stand")

		slot0_1.charLT = LeanTween.delayedCall(4.666666666666667, System.Action(slot0)).uniqueId
	end)
	seriesAsync(slot4, function ()
		slot0_1.charLT = nil

		slot0_1:DoCharAction()
	end)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot0.charLT then
		LeanTween.cancel(slot0.charLT)

		slot0.charLT = nil
	end
end

return slot0
