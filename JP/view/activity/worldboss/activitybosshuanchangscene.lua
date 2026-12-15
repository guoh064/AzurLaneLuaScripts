local slot0_0
slot0_0 = class("ActivityBossHuanChangScene", import(".ActivityBossSceneTemplate"))

slot0_0.getUIName = function(slot0)
	return "ActivityBossHuanChangUI"
end

slot0_0.init = function(slot0_1)
	local slot4
	slot0_1.mainTF = slot0_1._tf:Find("adapt")
	slot0_1.bg = slot0_1._tf:Find("bg")
	slot0_1.bottom = slot0_1.mainTF:Find("bottom")
	slot0_1.hpBar = slot0_1.bottom:Find("progress")
	slot0_1.barList = {}

	for slot4 = 1, 4 do
		slot0_1.barList[slot4] = slot0_1.hpBar:Find(slot4)
	end

	slot0_1.progressDigit = slot0_1.bottom:Find("digit")
	slot0_1.digitbig = slot0_1.progressDigit:Find("big")
	slot0_1.digitsmall = slot0_1.progressDigit:Find("small")
	slot0_1.left = slot0_1.mainTF:Find("left")
	slot0_1.right = slot0_1.mainTF:Find("right")
	slot0_1.rankTF = slot0_1.right:Find("rank")
	slot4 = "layout"
	slot0_1.rankList = CustomIndexLayer.Clone2Full(slot0_1.rankTF:Find(slot4), 3)

	for slot4, slot5 in ipairs(slot0_1.rankList) do
		setActive(slot5, false)
	end

	slot0_1.stageList = {}

	for slot4 = 1, 4 do
		slot0_1.stageList[slot4] = slot0_1.right:Find(slot4)
	end

	slot0_1.stageSP = slot0_1.right:Find("6")

	if not IsNil(slot0_1.stageSP) then
		setActive(slot0_1.stageSP, false)
	end

	slot0_1.awardFlash = slot0_1.right:Find("ptaward/flash")
	slot0_1.awardBtn = slot0_1.right:Find("ptaward/button")
	slot0_1.ptScoreTxt = slot0_1.right:Find("ptaward/Text")
	slot0_1.top = slot0_1.mainTF:Find("top")
	slot0_1.ticketNum = slot0_1.top:Find("ticket/Text")
	slot0_1.helpBtn = slot0_1.top:Find("help")

	onButton(slot0_1, slot0_1.top:Find("back_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	setActive(slot0_1.top, false)
	setAnchoredPosition(slot0_1.top, {
		y = 1080
	})
	setActive(slot0_1.left, false)
	setAnchoredPosition(slot0_1.left, {
		x = -1920
	})
	setActive(slot0_1.right, false)
	setAnchoredPosition(slot0_1.right, {
		x = 1920
	})
	setActive(slot0_1.bottom, false)
	setAnchoredPosition(slot0_1.bottom, {
		y = -1080
	})
	slot0_1:buildCommanderPanel()
end

slot0_0.UpdateDropItems = function(slot0_1)
	local slot1, slot2, slot6
	slot1 = ipairs
	slot2 = slot0_1.contextData.DisplayItems or {}

	for slot4, slot5 in slot1(slot2) do
		local slot7_1
		slot6 = slot0_1.barList[slot4]
		slot6 = slot6:Find("milestone/item")
		slot7_1 = {
			type = slot0_1.contextData.DisplayItems[5 - slot4][1],
			id = slot0_1.contextData.DisplayItems[5 - slot4][2],
			count = slot0_1.contextData.DisplayItems[5 - slot4][3]
		}

		updateDrop(slot6:GetChild(0), slot7_1)
		onButton(slot0_1, slot6, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot7_1)
		end, SFX_PANEL)
	end
end

slot0_0.UpdatePage = function(slot0)
	local slot1, slot7, slot20, slot21
	slot1 = slot0.contextData.bossHP

	setText(slot0.digitbig, math.floor(slot1 / 100))

	slot6 = slot1 % 100

	setText(slot0.digitsmall, string.format("%02d", slot6) .. "%")

	slot2 = pg.TimeMgr.GetInstance()

	for slot6 = 1, 4 do
		slot7 = slot0.barList[slot6]

		setSlider(slot7:Find("Slider"), 0, 2500, math.min(math.max(slot1 - (slot6 - 1) * 2500, 0), 2500))

		slot8 = slot0.contextData.mileStones[5 - slot6]

		setActive(slot7:Find("milestone/item"), not slot8)
		setActive(slot7:Find("milestone/time"), slot8)

		if slot8 then
			setText(slot7:Find("milestone/time/Text"), slot2:STimeDescC(slot0.contextData.mileStones[5 - slot6], "%m/%d/%H:%M"))
		end
	end

	for slot6 = 1, #slot0.stageList - 1 do
		slot7 = slot0.contextData.normalStageIDs[slot6]
		slot8 = slot0.stageList[slot6]

		for slot12, slot13 in ipairs(slot0.contextData.ticketInitPools) do
			for slot17, slot18 in ipairs(slot13[1]) do
				if slot18 == slot7 then
					slot20 = slot0.contextData.stageTickets[slot7]
					slot20 = slot20 or 0
					slot21 = slot8:Find("count")

					setActive(slot21, slot20 > 0)
					setText(slot21:Find("res"), slot20)
					setText(slot21:Find("max"), slot13[2])
				end
			end
		end
	end

	setText(slot0.ptScoreTxt, slot0.contextData.ptData.count)
	setActive(slot0.awardFlash, slot0.contextData.ptData:CanGetAward())

	if slot0.bonusWindow and slot0.bonusWindow:IsShowing() then
		slot0.bonusWindow.buffer:UpdateView(slot0.contextData.ptData)
	end

	setText(slot0.ticketNum, slot0:GetEXTicket())
end

slot0_0.UpdateRank = function(slot0, slot1)
	local slot6, slot7, slot8
	slot1 = slot1 or {}

	for slot5 = 1, #slot0.rankList do
		slot6 = slot0.rankList[slot5]

		setActive(slot6, slot5 <= #slot1)

		if slot5 <= #slot1 then
			slot7 = slot6:Find("Text")
			slot8 = tostring(slot1[slot5].name)

			if #slot8 >= 11 then
				slot7:GetComponent(typeof(Text)).fontSize = 23
			else
				slot7:GetComponent(typeof(Text)).fontSize = 28
			end

			setText(slot7, slot8)
		end
	end
end

return slot0_0
